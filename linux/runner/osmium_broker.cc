#include "osmium_broker.h"

#include <sys/stat.h>
#include <sys/un.h>
#include <sys/types.h>
#include <unistd.h>

#include <algorithm>
#include <cerrno>
#include <cstring>
#include <memory>
#include <utility>

namespace {
constexpr gsize kMaximumRequestBytes = 64 * 1024;
constexpr guint kSocketTimeoutSeconds = 15;

std::string JoinRuntimePath(const gchar* runtime) {
  if (!runtime || !*runtime) return {};
  std::string path(runtime);
  if (path.back() != '/') path.push_back('/');
  path += "osmium-remote.sock";
  // AF_UNIX paths are limited to a little over one hundred bytes on Linux.
  // Keep the default name short and refuse an unusable override instead of
  // silently falling back to an unprotected directory.
  if (path.size() >= sizeof(sockaddr_un::sun_path)) return {};
  return path;
}

bool EnsureProtectedRuntimeDirectory(const std::string& socket_path) {
  const auto slash = socket_path.find_last_of('/');
  if (slash == std::string::npos || slash == 0) return false;
  const std::string directory = socket_path.substr(0, slash);
  struct stat info {};
  if (lstat(directory.c_str(), &info) != 0) {
    if (errno != ENOENT || g_mkdir_with_parents(directory.c_str(), 0700) != 0) {
      return false;
    }
    if (lstat(directory.c_str(), &info) != 0) return false;
  }
  return S_ISDIR(info.st_mode) && info.st_uid == getuid() &&
         (info.st_mode & 0077) == 0;
}

bool RemoveStaleSocket(const std::string& path) {
  struct stat info {};
  if (lstat(path.c_str(), &info) != 0) return errno == ENOENT;
  if (!S_ISSOCK(info.st_mode) || info.st_uid != getuid() ||
      (info.st_mode & 0077) != 0) {
    return false;
  }

  // Never unlink another live broker.  A connection that succeeds means the
  // existing socket belongs to a running instance and must be preserved.
  GError* error = nullptr;
  auto* client = g_socket_client_new();
  auto* address = g_unix_socket_address_new(path.c_str());
  auto* connection = g_socket_client_connect(client,
                                             G_SOCKET_CONNECTABLE(address),
                                             nullptr, &error);
  if (connection) {
    g_object_unref(connection);
    g_object_unref(address);
    g_object_unref(client);
    if (error) g_error_free(error);
    return false;
  }
  if (error) g_error_free(error);
  g_object_unref(address);
  g_object_unref(client);
  return unlink(path.c_str()) == 0 || errno == ENOENT;
}

std::string ErrorJson(const gchar* message) {
  // Error messages are intentionally generic.  Request data is never included
  // in socket or stderr diagnostics.
  (void)message;
  return R"({"ok":false,"error":"broker_unavailable"})";
}
}  // namespace

struct OsmiumBroker::Client {
  GSocketConnection* connection = nullptr;
  std::string request;
};

OsmiumBroker::OsmiumBroker(GApplication* application)
    : application_(application), socket_path_(RuntimeSocketPath()) {}

OsmiumBroker::~OsmiumBroker() {
  Stop();
  ClearFlutterChannel();
  for (auto* client : pending_) {
    if (client->connection) g_object_unref(client->connection);
    delete client;
  }
  pending_.clear();
}

std::string OsmiumBroker::RuntimeSocketPath() {
  const gchar* override = g_getenv("OSMIUM_RUNTIME_SOCKET");
  if (override && *override) {
    const std::string value(override);
    if (value.size() < sizeof(sockaddr_un::sun_path)) return value;
    return {};
  }
  if (auto path = JoinRuntimePath(g_get_user_runtime_dir()); !path.empty()) {
    return path;
  }
  // Some minimal desktops omit XDG_RUNTIME_DIR.  Keep the fallback under a
  // private, mode-0700 application directory instead of using /tmp.
  const auto* cache = g_get_user_cache_dir();
  if (!cache || !*cache) return {};
  std::string fallback(cache);
  if (fallback.back() != '/') fallback.push_back('/');
  fallback += "osmium/runtime/osmium-remote.sock";
  return fallback.size() < sizeof(sockaddr_un::sun_path) ? fallback : std::string{};
}

bool OsmiumBroker::Start() {
  if (service_) return true;
  if (socket_path_.empty() || !EnsureProtectedRuntimeDirectory(socket_path_) ||
      !RemoveStaleSocket(socket_path_)) {
    return false;
  }

  service_ = g_socket_service_new();
  g_signal_connect(service_, "incoming", G_CALLBACK(&OsmiumBroker::OnIncoming),
                   this);

  GError* error = nullptr;
  auto* address = g_unix_socket_address_new(socket_path_.c_str());
  const bool added = g_socket_listener_add_address(
      G_SOCKET_LISTENER(service_), G_SOCKET_ADDRESS(address),
      G_SOCKET_TYPE_STREAM, G_SOCKET_PROTOCOL_DEFAULT, nullptr, nullptr,
      &error);
  g_object_unref(address);
  if (!added) {
    if (error) g_error_free(error);
    g_clear_object(&service_);
    return false;
  }
  if (chmod(socket_path_.c_str(), 0600) != 0) {
    g_socket_listener_close(G_SOCKET_LISTENER(service_));
    g_clear_object(&service_);
    unlink(socket_path_.c_str());
    return false;
  }
  struct stat info {};
  if (lstat(socket_path_.c_str(), &info) != 0 || !S_ISSOCK(info.st_mode) ||
      info.st_uid != getuid() || (info.st_mode & 0077) != 0) {
    g_socket_listener_close(G_SOCKET_LISTENER(service_));
    g_clear_object(&service_);
    unlink(socket_path_.c_str());
    return false;
  }
  g_socket_service_start(service_);
  return true;
}

void OsmiumBroker::Stop() {
  if (!service_) return;
  g_socket_service_stop(service_);
  g_socket_listener_close(G_SOCKET_LISTENER(service_));
  g_clear_object(&service_);
  if (!socket_path_.empty()) unlink(socket_path_.c_str());
}

void OsmiumBroker::SetFlutterChannel(FlMethodChannel* channel) {
  if (flutter_channel_ == channel) return;
  ClearFlutterChannel();
  if (channel) flutter_channel_ = FL_METHOD_CHANNEL(g_object_ref(channel));
  if (!flutter_channel_) return;
  auto pending = std::move(pending_);
  pending_.clear();
  for (auto* client : pending) Dispatch(client);
}

void OsmiumBroker::ClearFlutterChannel() {
  g_clear_object(&flutter_channel_);
}

bool OsmiumBroker::IsPeerAllowed(GSocketConnection* connection) {
  if (!connection) return false;
  GError* error = nullptr;
  auto* credentials = g_socket_get_credentials(
      g_socket_connection_get_socket(connection), &error);
  if (error) g_error_free(error);
  if (!credentials) return false;
  error = nullptr;
  const auto uid = g_credentials_get_unix_user(credentials, &error);
  if (error) {
    g_error_free(error);
    return false;
  }
  return uid == static_cast<guint64>(getuid());
}

gboolean OsmiumBroker::OnIncoming(GSocketService*, GSocketConnection* connection,
                                  GObject*, gpointer user_data) {
  auto* broker = static_cast<OsmiumBroker*>(user_data);
  if (!IsPeerAllowed(connection)) return FALSE;

  auto* socket = g_socket_connection_get_socket(connection);
  g_socket_set_timeout(socket, kSocketTimeoutSeconds);
  auto* input = g_io_stream_get_input_stream(G_IO_STREAM(connection));
  auto* reader = g_data_input_stream_new(input);
  gsize length = 0;
  GError* error = nullptr;
  gchar* line = g_data_input_stream_read_line(G_DATA_INPUT_STREAM(reader),
                                              &length, nullptr, &error);
  g_object_unref(reader);
  if (error) g_error_free(error);
  if (!line || length == 0 || length > kMaximumRequestBytes ||
      !g_utf8_validate(line, static_cast<gssize>(length), nullptr)) {
    g_free(line);
    return FALSE;
  }

  auto* client = new Client{
      G_SOCKET_CONNECTION(g_object_ref(connection)),
      std::string(line, length),
  };
  g_free(line);
  broker->Dispatch(client);
  return TRUE;
}

void OsmiumBroker::Dispatch(Client* client) {
  if (!client) return;
  if (!flutter_channel_) {
    if (pending_.size() >= 16) {
      Reply(client, R"({"ok":false,"error":"broker_busy"})");
      delete client;
      return;
    }
    pending_.push_back(client);
    return;
  }

  g_autoptr(FlValue) value = fl_value_new_string(client->request.c_str());
  fl_method_channel_invoke_method(flutter_channel_, "linuxBrokerRequest", value,
                                  nullptr, &OsmiumBroker::OnFlutterReply,
                                  client);
}

void OsmiumBroker::Reply(Client* client, const std::string& response) {
  if (!client) return;
  auto* output = g_io_stream_get_output_stream(G_IO_STREAM(client->connection));
  gsize written = 0;
  GError* error = nullptr;
  const auto* data = response.data();
  const auto size = response.size();
  if (!g_output_stream_write_all(output, data, size, &written, nullptr, &error)) {
    if (error) g_error_free(error);
  } else {
    const gchar newline = '\n';
    written = 0;
    if (!g_output_stream_write_all(output, &newline, 1, &written, nullptr,
                                   &error) &&
        error) {
      g_error_free(error);
    }
    g_output_stream_flush(output, nullptr, nullptr);
  }
  g_io_stream_close(G_IO_STREAM(client->connection), nullptr, nullptr);
  g_object_unref(client->connection);
  client->connection = nullptr;
}

void OsmiumBroker::OnFlutterReply(GObject* source_object, GAsyncResult* result,
                                  gpointer user_data) {
  auto* client = static_cast<Client*>(user_data);
  auto* channel = FL_METHOD_CHANNEL(source_object);
  GError* error = nullptr;
  g_autoptr(FlValue) response =
      fl_method_channel_invoke_method_finish(channel, result, &error);
  std::string payload;
  if (!response || fl_value_get_type(response) != FL_VALUE_TYPE_STRING) {
    payload = ErrorJson(error ? error->message : nullptr);
  } else {
    const auto* text = fl_value_get_string(response);
    payload = text ? text : ErrorJson(nullptr);
    // Responses are newline-delimited.  The Dart broker emits compact JSON,
    // but reject a malformed multiline response rather than framing ambiguity.
    if (payload.find_first_of("\r\n") != std::string::npos) {
      payload = ErrorJson(nullptr);
    }
  }
  if (error) g_error_free(error);
  Reply(client, payload);
  delete client;
}
