#include "osmium_broker.h"

#include <sys/stat.h>
#include <sys/un.h>
#include <sys/types.h>
#include <unistd.h>

#include <fcntl.h>
#include <algorithm>
#include <array>
#include <cerrno>
#include <cstring>
#include <optional>
#include <string_view>
#include <utility>

bool QueueOsmiumDeepLink(const char* uri);

namespace {
constexpr gsize kMaximumRequestBytes = 64 * 1024;
constexpr guint kSocketTimeoutSeconds = 15;

std::string JoinRuntimePath(const gchar* runtime) {
  if (!runtime || !*runtime) return {};
  std::string path(runtime);
  if (path.back() != '/') path.push_back('/');
  path += "osmium-remote/osmium-remote.sock";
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
  g_socket_client_set_timeout(client, 1);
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

void SecureClearString(std::string* value) {
  if (!value) return;
  std::fill(value->begin(), value->end(), '\0');
  value->clear();
}

std::optional<std::string> JsonStringField(std::string_view json,
                                           std::string_view field) {
  const std::string needle = "\"" + std::string(field) + "\"";
  const auto key = json.find(needle);
  if (key == std::string_view::npos) return std::nullopt;
  auto cursor = key + needle.size();
  while (cursor < json.size() && g_ascii_isspace(json[cursor])) ++cursor;
  if (cursor >= json.size() || json[cursor] != ':') return std::nullopt;
  ++cursor;
  while (cursor < json.size() && g_ascii_isspace(json[cursor])) ++cursor;
  if (cursor >= json.size() || json[cursor] != '"') return std::nullopt;
  ++cursor;
  std::string value;
  value.reserve(32);
  while (cursor < json.size()) {
    const char c = json[cursor++];
    if (c == '"') return value;
    if (c != '\\' || cursor >= json.size()) {
      value.push_back(c);
      continue;
    }
    const char escaped = json[cursor++];
    switch (escaped) {
      case '"': value.push_back('"'); break;
      case '\\': value.push_back('\\'); break;
      case '/': value.push_back('/'); break;
      case 'b': value.push_back('\b'); break;
      case 'f': value.push_back('\f'); break;
      case 'n': value.push_back('\n'); break;
      case 'r': value.push_back('\r'); break;
      case 't': value.push_back('\t'); break;
      default: return std::nullopt;
    }
  }
  return std::nullopt;
}

bool ConstantTimeEquals(std::string_view left, std::string_view right) {
  const size_t length = std::max(left.size(), right.size());
  unsigned char difference = static_cast<unsigned char>(left.size() ^ right.size());
  for (size_t i = 0; i < length; ++i) {
    const auto a = i < left.size() ? static_cast<unsigned char>(left[i]) : 0;
    const auto b = i < right.size() ? static_cast<unsigned char>(right[i]) : 0;
    difference = static_cast<unsigned char>(difference | (a ^ b));
  }
  return difference == 0;
}

void SkipJsonWhitespace(std::string_view json, size_t* cursor) {
  while (*cursor < json.size() && g_ascii_isspace(json[*cursor])) ++*cursor;
}

bool ParseJsonString(std::string_view json, size_t* cursor, std::string* value) {
  if (*cursor >= json.size() || json[*cursor] != '"') return false;
  ++*cursor;
  value->clear();
  while (*cursor < json.size()) {
    const char c = json[(*cursor)++];
    if (c == '"') return true;
    if (static_cast<unsigned char>(c) < 0x20) return false;
    if (c != '\\' || *cursor >= json.size()) {
      value->push_back(c);
      continue;
    }
    const char escaped = json[(*cursor)++];
    switch (escaped) {
      case '"': value->push_back('"'); break;
      case '\\': value->push_back('\\'); break;
      case '/': value->push_back('/'); break;
      case 'b': value->push_back('\b'); break;
      case 'f': value->push_back('\f'); break;
      case 'n': value->push_back('\n'); break;
      case 'r': value->push_back('\r'); break;
      case 't': value->push_back('\t'); break;
      default: return false;
    }
  }
  return false;
}

bool ParseJsonObjectRaw(std::string_view json, size_t* cursor,
                        std::string* raw) {
  if (*cursor >= json.size() || json[*cursor] != '{') return false;
  const auto start = (*cursor)++;
  int depth = 1;
  bool quoted = false;
  bool escaped = false;
  while (*cursor < json.size()) {
    const char c = json[(*cursor)++];
    if (escaped) {
      escaped = false;
      continue;
    }
    if (quoted && c == '\\') {
      escaped = true;
      continue;
    }
    if (c == '"') {
      quoted = !quoted;
      continue;
    }
    if (quoted) continue;
    if (c == '{') ++depth;
    else if (c == '}' && --depth == 0) {
      *raw = std::string(json.substr(start, *cursor - start));
      return true;
    }
  }
  return false;
}

bool ParseStrictEnvelope(std::string_view json, std::string* auth,
                         std::string* payload) {
  size_t cursor = 0;
  SkipJsonWhitespace(json, &cursor);
  if (cursor >= json.size() || json[cursor++] != '{') return false;
  bool got_auth = false;
  bool got_payload = false;
  while (true) {
    SkipJsonWhitespace(json, &cursor);
    std::string key;
    if (!ParseJsonString(json, &cursor, &key)) return false;
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size() || json[cursor++] != ':') return false;
    SkipJsonWhitespace(json, &cursor);
    if (key == "auth") {
      if (got_auth || !ParseJsonString(json, &cursor, auth)) return false;
      got_auth = true;
    } else if (key == "payload") {
      if (got_payload || !ParseJsonObjectRaw(json, &cursor, payload)) return false;
      got_payload = true;
    } else {
      return false;
    }
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size()) return false;
    if (json[cursor] == '}') {
      ++cursor;
      break;
    }
    if (json[cursor++] != ',') return false;
  }
  SkipJsonWhitespace(json, &cursor);
  return cursor == json.size() && got_auth && got_payload;
}

bool IsRequestId(const std::string& value) {
  return value.size() == 32 && std::all_of(value.begin(), value.end(), [](unsigned char c) {
    return (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') ||
        (c >= 'A' && c <= 'F');
  });
}

bool ValidatePayloadSchema(std::string_view json) {
  size_t cursor = 0;
  SkipJsonWhitespace(json, &cursor);
  if (cursor >= json.size() || json[cursor++] != '{') return false;
  std::set<std::string> string_keys;
  std::set<std::string> keys;
  bool json_flag = false;
  bool agreements_flag = false;
  while (true) {
    SkipJsonWhitespace(json, &cursor);
    std::string key;
    if (!ParseJsonString(json, &cursor, &key) || !keys.insert(key).second) return false;
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size() || json[cursor++] != ':') return false;
    SkipJsonWhitespace(json, &cursor);
    if (key == "json") {
      if (json.substr(cursor, 4) != "true") return false;
      cursor += 4;
      json_flag = true;
    } else if (key == "accept_agreements") {
      if (json.substr(cursor, 4) != "true") return false;
      cursor += 4;
      agreements_flag = true;
    } else {
      std::string value;
      if (!ParseJsonString(json, &cursor, &value)) return false;
      string_keys.insert(key);
      SecureClearString(&value);
    }
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size()) return false;
    if (json[cursor] == '}') {
      ++cursor;
      break;
    }
    if (json[cursor++] != ',') return false;
  }
  SkipJsonWhitespace(json, &cursor);
  if (cursor != json.size() || !string_keys.contains("command") ||
      !string_keys.contains("request_id")) {
    return false;
  }
  const auto command = JsonStringField(json, "command");
  const auto request_id = JsonStringField(json, "request_id");
  if (!command || !request_id || !IsRequestId(*request_id)) return false;
  if (*command == "open") {
    return keys.size() == 3 && !json_flag && string_keys.contains("uri");
  }
  if (*command == "account") {
    return keys.size() == 3 && json_flag;
  }
  if (*command == "account.login-key") {
    if (!(json_flag && agreements_flag &&
          string_keys.contains("login_key") && string_keys.contains("code"))) {
      return false;
    }
    if (keys.size() == 6) return true;
    if (keys.size() != 7 || !string_keys.contains("factor")) return false;
    const auto factor = JsonStringField(json, "factor");
    return factor && *factor == "email";
  }
  if (*command == "account.login-ticket") {
    return keys.size() == 6 && json_flag && agreements_flag &&
        string_keys.contains("ticket") && string_keys.contains("state");
  }
  return false;
}

std::optional<std::string> StripJsonStringField(std::string_view json,
                                                std::string_view omitted) {
  size_t cursor = 0;
  SkipJsonWhitespace(json, &cursor);
  if (cursor >= json.size() || json[cursor++] != '{') return std::nullopt;
  std::vector<std::string> members;
  while (true) {
    SkipJsonWhitespace(json, &cursor);
    const auto member_start = cursor;
    std::string key;
    if (!ParseJsonString(json, &cursor, &key)) return std::nullopt;
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size() || json[cursor++] != ':') return std::nullopt;
    SkipJsonWhitespace(json, &cursor);
    std::string string_value;
    if (cursor < json.size() && json[cursor] == '"') {
      if (!ParseJsonString(json, &cursor, &string_value)) return std::nullopt;
    } else if (json.substr(cursor, 4) == "true") {
      cursor += 4;
    } else {
      return std::nullopt;
    }
    if (key != omitted) members.emplace_back(json.substr(member_start, cursor - member_start));
    SkipJsonWhitespace(json, &cursor);
    if (cursor >= json.size()) return std::nullopt;
    if (json[cursor] == '}') {
      ++cursor;
      break;
    }
    if (json[cursor++] != ',') return std::nullopt;
  }
  SkipJsonWhitespace(json, &cursor);
  if (cursor != json.size() || members.empty()) return std::nullopt;
  std::string result = "{";
  for (size_t i = 0; i < members.size(); ++i) {
    if (i) result += ',';
    result += members[i];
  }
  result += '}';
  return result;
}
}  // namespace

struct OsmiumBroker::Client {
  GSocketConnection* connection = nullptr;
  std::string request;
  std::string request_id;
  gint64 expires_at = 0;

  ~Client() {
    if (connection) g_object_unref(connection);
    std::fill(request.begin(), request.end(), '\0');
    std::fill(request_id.begin(), request_id.end(), '\0');
  }
};

struct OsmiumBroker::Lifetime {
  OsmiumBroker* broker = nullptr;
};

struct OsmiumBroker::CachedResponse {
  std::string response;
  gint64 expires_at = 0;

  ~CachedResponse() { std::fill(response.begin(), response.end(), '\0'); }
};

struct OsmiumBroker::ReadState {
  std::weak_ptr<Lifetime> lifetime;
  GSocketConnection* connection = nullptr;
  GInputStream* input = nullptr;
  std::string line;
  std::array<gchar, 4096> buffer{};

  ~ReadState() {
    std::fill(line.begin(), line.end(), '\0');
    std::fill(buffer.begin(), buffer.end(), static_cast<gchar>(0));
  }
};

struct OsmiumBroker::FlutterRequest {
  std::weak_ptr<Lifetime> lifetime;
  GSocketConnection* connection = nullptr;
  std::string request_id;

  ~FlutterRequest() {
    if (connection) g_object_unref(connection);
    std::fill(request_id.begin(), request_id.end(), '\0');
  }
};

OsmiumBroker::OsmiumBroker(GApplication* application)
    : application_(application), socket_path_(RuntimeSocketPath()),
      lifetime_(std::make_shared<Lifetime>()) {
  lifetime_->broker = this;
}

OsmiumBroker::~OsmiumBroker() {
  if (lifetime_) lifetime_->broker = nullptr;
  Stop();
  ClearFlutterChannel();
  for (auto* client : pending_) {
    delete client;
  }
  pending_.clear();
  lifetime_.reset();
}

std::string OsmiumBroker::RuntimeAuthPathForSocket(
    const std::string& socket_path) {
  if (socket_path.empty() || socket_path.size() + 5 >= sizeof(sockaddr_un::sun_path)) {
    return {};
  }
  return socket_path + ".auth";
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

bool OsmiumBroker::IsValidAuthFile(const std::string& path) {
  struct stat info {};
  return lstat(path.c_str(), &info) == 0 && S_ISREG(info.st_mode) &&
         info.st_uid == getuid() && (info.st_mode & 0077) == 0 &&
         info.st_size > 0 && info.st_size <= 128;
}

bool OsmiumBroker::WriteAuthFile() {
  auth_path_ = RuntimeAuthPathForSocket(socket_path_);
  if (auth_path_.empty()) return false;
  struct stat info {};
  if (lstat(auth_path_.c_str(), &info) == 0) {
    if (info.st_uid != getuid() || S_ISDIR(info.st_mode) ||
        unlink(auth_path_.c_str()) != 0) {
      return false;
    }
  } else if (errno != ENOENT) {
    return false;
  }

  g_autofree gchar* uuid = g_uuid_string_random();
  if (!uuid || !*uuid) return false;
  auth_token_ = uuid;
  const int fd = open(auth_path_.c_str(), O_WRONLY | O_CREAT | O_EXCL | O_CLOEXEC,
                      0600);
  if (fd < 0) {
    auth_token_.clear();
    return false;
  }
  const auto length = auth_token_.size();
  size_t offset = 0;
  while (offset < length) {
    const auto written = write(fd, auth_token_.data() + offset, length - offset);
    if (written > 0) offset += static_cast<size_t>(written);
    else if (written < 0 && errno == EINTR) continue;
    else break;
  }
  const bool ok = offset == length && fchmod(fd, 0600) == 0;
  close(fd);
  if (!ok) {
    unlink(auth_path_.c_str());
    auth_token_.clear();
    return false;
  }
  return IsValidAuthFile(auth_path_);
}

bool OsmiumBroker::Start() {
  if (service_) return true;
  if (socket_path_.empty() || !EnsureProtectedRuntimeDirectory(socket_path_) ||
      !RemoveStaleSocket(socket_path_)) {
    return false;
  }
  if (!WriteAuthFile()) return false;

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
    unlink(auth_path_.c_str());
    auth_token_.clear();
    return false;
  }
  if (chmod(socket_path_.c_str(), 0600) != 0) {
    g_socket_listener_close(G_SOCKET_LISTENER(service_));
    g_clear_object(&service_);
    unlink(socket_path_.c_str());
    unlink(auth_path_.c_str());
    auth_token_.clear();
    return false;
  }
  struct stat info {};
  if (lstat(socket_path_.c_str(), &info) != 0 || !S_ISSOCK(info.st_mode) ||
      info.st_uid != getuid() || (info.st_mode & 0077) != 0) {
    g_socket_listener_close(G_SOCKET_LISTENER(service_));
    g_clear_object(&service_);
    unlink(socket_path_.c_str());
    unlink(auth_path_.c_str());
    auth_token_.clear();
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
  if (!auth_path_.empty()) unlink(auth_path_.c_str());
  auth_token_.clear();
}

void OsmiumBroker::SetFlutterChannel(FlMethodChannel* channel) {
  if (flutter_channel_ == channel) return;
  ClearFlutterChannel();
  if (channel) flutter_channel_ = FL_METHOD_CHANNEL(g_object_ref(channel));
  if (!flutter_channel_ || !flutter_ready_) return;
  auto pending = std::move(pending_);
  pending_.clear();
  for (auto* client : pending) {
    if (const auto request_id = JsonStringField(client->request, "request_id");
        request_id && !request_id->empty()) {
      in_flight_requests_.erase(*request_id);
    }
    Dispatch(client);
  }
}

void OsmiumBroker::SetFlutterReady() {
  flutter_ready_ = true;
  if (!flutter_channel_) return;
  auto pending = std::move(pending_);
  pending_.clear();
  for (auto* client : pending) {
    if (const auto request_id = JsonStringField(client->request, "request_id");
        request_id && !request_id->empty()) {
      in_flight_requests_.erase(*request_id);
    }
    Dispatch(client);
  }
}

void OsmiumBroker::ClearFlutterChannel() {
  flutter_ready_ = false;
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
  g_socket_set_blocking(socket, FALSE);
  g_socket_set_timeout(socket, kSocketTimeoutSeconds);
  auto* state = new ReadState{
      broker->lifetime_,
      G_SOCKET_CONNECTION(g_object_ref(connection)),
      G_INPUT_STREAM(g_object_ref(g_io_stream_get_input_stream(
          G_IO_STREAM(connection)))),
      {},
  };
  g_input_stream_read_async(state->input, state->buffer.data(),
                            state->buffer.size(), G_PRIORITY_DEFAULT, nullptr,
                            &OsmiumBroker::OnRead, state);
  return TRUE;
}

void OsmiumBroker::OnRead(GObject* source_object, GAsyncResult* result,
                          gpointer user_data) {
  auto* state = static_cast<ReadState*>(user_data);
  auto cleanup = [state] {
    if (state->input) g_object_unref(state->input);
    if (state->connection) g_object_unref(state->connection);
    delete state;
  };
  GError* error = nullptr;
  const auto count = g_input_stream_read_finish(
      G_INPUT_STREAM(source_object), result, &error);
  if (error) g_error_free(error);
  if (count <= 0) {
    cleanup();
    return;
  }

  state->line.append(state->buffer.data(), static_cast<size_t>(count));
  const auto newline = state->line.find('\n');
  if (newline == std::string::npos) {
    if (state->line.size() > kMaximumRequestBytes) {
      cleanup();
      return;
    }
    g_input_stream_read_async(state->input, state->buffer.data(),
                              state->buffer.size(), G_PRIORITY_DEFAULT, nullptr,
                              &OsmiumBroker::OnRead, state);
    return;
  }
  if (newline == 0 || newline > kMaximumRequestBytes) {
    cleanup();
    return;
  }

  std::string request = state->line.substr(0, newline);
  if (!request.empty() && request.back() == '\r') request.pop_back();
  if (request.empty() || request.size() > kMaximumRequestBytes ||
      !g_utf8_validate(request.data(), static_cast<gssize>(request.size()),
                       nullptr)) {
    cleanup();
    return;
  }
  auto* client = new Client{state->connection, std::move(request), {}, 0};
  client->expires_at = g_get_monotonic_time() + 15 * G_TIME_SPAN_SECOND;
  const auto lifetime = state->lifetime.lock();
  state->connection = nullptr;
  cleanup();
  if (!lifetime || !lifetime->broker) {
    delete client;
    return;
  }
  lifetime->broker->DispatchAuthenticated(client);
}

void OsmiumBroker::DispatchAuthenticated(Client* client) {
  std::string auth;
  std::string payload;
  if (!ParseStrictEnvelope(client->request, &auth, &payload) ||
      !ValidatePayloadSchema(payload) || !ConstantTimeEquals(auth, auth_token_)) {
    Reply(client, R"({"ok":false,"error":"broker_unavailable"})");
    delete client;
    return;
  }
  client->request = std::move(payload);
  std::fill(auth.begin(), auth.end(), '\0');
  Dispatch(client);
}

void OsmiumBroker::Dispatch(Client* client) {
  if (!client) return;
  if (client->expires_at > 0 && client->expires_at <= g_get_monotonic_time()) {
    Reply(client, R"({"ok":false,"error":"broker_unavailable"})");
    delete client;
    return;
  }
  PruneCompletedRequests();
  const auto request_id = JsonStringField(client->request, "request_id");
  if (request_id && !request_id->empty()) {
    client->request_id = *request_id;
    if (const auto completed = completed_requests_.find(*request_id);
        completed != completed_requests_.end()) {
      Reply(client, completed->second.response);
      delete client;
      return;
    }
    if (!in_flight_requests_.insert(*request_id).second) {
      Reply(client, R"({"ok":false,"error":"request_in_progress"})");
      delete client;
      return;
    }
  }
  if (const auto command = JsonStringField(client->request, "command");
      command && *command == "open") {
    const auto uri = JsonStringField(client->request, "uri");
    const bool accepted = uri && QueueOsmiumDeepLink(uri->c_str());
    Complete(client, accepted ? R"({"ok":true})"
                              : R"({"ok":false,"error":"invalid_uri"})");
    return;
  }
  if (!flutter_channel_ || !flutter_ready_) {
    if (pending_.size() >= 16) {
      Complete(client, R"({"ok":false,"error":"broker_busy"})");
      return;
    }
    pending_.push_back(client);
    return;
  }

  auto flutter_payload = StripJsonStringField(client->request, "request_id");
  if (!flutter_payload) {
    Complete(client, R"({"ok":false,"error":"broker_unavailable"})");
    return;
  }
  g_autoptr(FlValue) value = fl_value_new_string(flutter_payload->c_str());
  SecureClearString(&*flutter_payload);
  auto* pending = new FlutterRequest{
      lifetime_, G_SOCKET_CONNECTION(g_object_ref(client->connection)),
      request_id.value_or("")};
  fl_method_channel_invoke_method(flutter_channel_, "linuxBrokerRequest", value,
                                  nullptr, &OsmiumBroker::OnFlutterReply,
                                  pending);
  std::fill(client->request.begin(), client->request.end(), '\0');
  client->request.clear();
  delete client;
}

void OsmiumBroker::PruneCompletedRequests() {
  const auto now = g_get_monotonic_time();
  for (auto it = completed_requests_.begin(); it != completed_requests_.end();) {
    if (it->second.expires_at <= now) it = completed_requests_.erase(it);
    else ++it;
  }
}

void OsmiumBroker::Complete(Client* client, const std::string& response) {
  if (!client) return;
  if (!client->request_id.empty()) {
    in_flight_requests_.erase(client->request_id);
    PruneCompletedRequests();
    if (completed_requests_.size() < 128) {
      completed_requests_[client->request_id] = CachedResponse{
          response, g_get_monotonic_time() + 30 * G_TIME_SPAN_SECOND};
    }
  }
  Reply(client, response);
  delete client;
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
  auto* pending = static_cast<FlutterRequest*>(user_data);
  const auto lifetime = pending->lifetime.lock();
  auto* channel = FL_METHOD_CHANNEL(source_object);
  GError* error = nullptr;
  g_autoptr(FlMethodResponse) method_response =
      fl_method_channel_invoke_method_finish(channel, result, &error);
  FlValue* response = nullptr;
  if (method_response && !error) {
    response = fl_method_response_get_result(method_response, &error);
  }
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
  auto* client = new Client{pending->connection, {}, {}, 0};
  pending->connection = nullptr;
  client->request_id = pending->request_id;
  if (lifetime && lifetime->broker) {
    lifetime->broker->Complete(client, payload);
  } else {
    Reply(client, R"({"ok":false,"error":"broker_unavailable"})");
    delete client;
  }
  delete pending;
}
