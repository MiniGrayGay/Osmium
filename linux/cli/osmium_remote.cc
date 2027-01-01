#include <sys/poll.h>
#include <sys/socket.h>
#include <sys/stat.h>
#include <sys/types.h>
#include <sys/un.h>
#include <unistd.h>

#include <algorithm>
#include <array>
#include <chrono>
#include <cerrno>
#include <cstdlib>
#include <cstring>
#include <fcntl.h>
#include <iostream>
#include <optional>
#include <random>
#include <string>
#include <string_view>
#include <vector>

namespace {
constexpr int kBrokerWaitMs = 15000;
constexpr size_t kMaximumResponseBytes = 1024 * 1024;
constexpr size_t kMaximumSecretBytes = 128;
using Clock = std::chrono::steady_clock;

void SecureClear(std::string* value) {
  if (!value) return;
  std::fill(value->begin(), value->end(), '\0');
  value->clear();
}

std::optional<std::string> RuntimeSocketPath() {
  if (const char* override = std::getenv("OSMIUM_RUNTIME_SOCKET"); override &&
      *override) {
    if (std::strlen(override) >= sizeof(sockaddr_un::sun_path)) return std::nullopt;
    return std::string(override);
  }
  const char* runtime = std::getenv("XDG_RUNTIME_DIR");
  std::string path;
  if (runtime && *runtime) {
    path = std::string(runtime) + "/osmium-remote";
  } else {
    const char* cache = std::getenv("XDG_CACHE_HOME");
    const char* home = std::getenv("HOME");
    if (cache && *cache) {
      path = cache;
      if (path.back() != '/') path.push_back('/');
      path += "osmium/runtime";
    } else {
      if (!home || !*home) return std::nullopt;
      path = std::string(home) + "/.cache/osmium/runtime";
    }
  }
  if (path.back() != '/') path.push_back('/');
  path += "osmium-remote.sock";
  if (path.size() >= sizeof(sockaddr_un::sun_path)) return std::nullopt;
  return path;
}

bool IsOsmiumUri(std::string_view value) {
  const auto colon = value.find(':');
  if (colon == std::string_view::npos || colon != 6) return false;
  for (size_t i = 0; i < colon; ++i) {
    const char c = value[i] >= 'A' && value[i] <= 'Z'
                       ? static_cast<char>(value[i] - 'A' + 'a')
                       : value[i];
    if (c != "osmium"[i]) return false;
  }
  return true;
}

bool ProtectedSocket(const std::string& path) {
  struct stat info {};
  if (lstat(path.c_str(), &info) != 0) return false;
  if (!S_ISSOCK(info.st_mode) || info.st_uid != getuid() ||
      (info.st_mode & 0077) != 0) {
    return false;
  }
  const auto slash = path.find_last_of('/');
  if (slash == std::string::npos || slash == 0) return false;
  const auto directory = path.substr(0, slash);
  struct stat parent {};
  return lstat(directory.c_str(), &parent) == 0 && S_ISDIR(parent.st_mode) &&
         parent.st_uid == getuid() && (parent.st_mode & 0077) == 0;
}

// Returns true when a stale path was removed. A successful probe means the
// broker is alive, so callers must keep retrying and must never unlink it.
bool RemoveStaleSocket(const std::string& path) {
  if (!ProtectedSocket(path)) return false;
  struct stat before {};
  if (lstat(path.c_str(), &before) != 0) return false;
  const int fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
  if (fd < 0) return false;
  const int flags = fcntl(fd, F_GETFL, 0);
  if (flags < 0 || fcntl(fd, F_SETFL, flags | O_NONBLOCK) != 0) {
    close(fd);
    return false;
  }
  sockaddr_un address {};
  address.sun_family = AF_UNIX;
  std::strncpy(address.sun_path, path.c_str(), sizeof(address.sun_path) - 1);
  bool live = connect(fd, reinterpret_cast<const sockaddr*>(&address),
                      sizeof(address)) == 0;
  if (!live && errno == EINPROGRESS) {
    pollfd descriptor {fd, POLLOUT, 0};
    live = poll(&descriptor, 1, 100) > 0;
    if (live) {
      int error = 0;
      socklen_t length = sizeof(error);
      live = getsockopt(fd, SOL_SOCKET, SO_ERROR, &error, &length) == 0 &&
             error == 0;
    }
  }
  close(fd);
  if (live) return false;
  struct stat after {};
  if (lstat(path.c_str(), &after) == 0 && after.st_dev == before.st_dev &&
      after.st_ino == before.st_ino && S_ISSOCK(after.st_mode) &&
      after.st_uid == getuid() && (after.st_mode & 0077) == 0) {
    if (unlink(path.c_str()) != 0 && errno != ENOENT) return false;
    const auto auth = path + ".auth";
    struct stat auth_info {};
    if (lstat(auth.c_str(), &auth_info) == 0 && S_ISREG(auth_info.st_mode) &&
        auth_info.st_uid == getuid() && (auth_info.st_mode & 0077) == 0) {
      unlink(auth.c_str());
    }
    return true;
  }
  return false;
}

std::optional<std::string> ReadAuthToken(const std::string& socket_path) {
  const auto path = socket_path + ".auth";
  struct stat info {};
  if (lstat(path.c_str(), &info) != 0 || !S_ISREG(info.st_mode) ||
      info.st_uid != getuid() || (info.st_mode & 0077) != 0 ||
      info.st_size < 16 || info.st_size > 128) {
    return std::nullopt;
  }
  const int fd = open(path.c_str(), O_RDONLY | O_CLOEXEC | O_NOFOLLOW);
  if (fd < 0) return std::nullopt;
  std::string token(static_cast<size_t>(info.st_size), '\0');
  size_t offset = 0;
  while (offset < token.size()) {
    const auto count = read(fd, token.data() + offset, token.size() - offset);
    if (count > 0) offset += static_cast<size_t>(count);
    else if (count < 0 && errno == EINTR) continue;
    else {
      close(fd);
      return std::nullopt;
    }
  }
  close(fd);
  if (token.find_first_not_of("0123456789abcdefABCDEF-") != std::string::npos) {
    return std::nullopt;
  }
  return token;
}

bool WaitFor(int fd, short events, Clock::time_point deadline) {
  const auto remaining = std::chrono::duration_cast<std::chrono::milliseconds>(
      deadline - Clock::now()).count();
  if (remaining <= 0) return false;
  pollfd descriptor {fd, events, 0};
  return poll(&descriptor, 1, static_cast<int>(remaining)) > 0 &&
         (descriptor.revents & (events | POLLERR | POLLHUP)) != 0;
}

bool WriteAll(int fd, std::string_view data, Clock::time_point deadline) {
  while (!data.empty()) {
    const ssize_t count = write(fd, data.data(), data.size());
    if (count > 0) {
      data.remove_prefix(static_cast<size_t>(count));
      continue;
    }
    if (count < 0 && errno == EINTR) continue;
    if (count < 0 && (errno == EAGAIN || errno == EWOULDBLOCK) &&
        WaitFor(fd, POLLOUT, deadline)) {
      continue;
    }
    return false;
  }
  return true;
}

std::optional<std::string> SendRequest(const std::string& path,
                                       const std::string& request,
                                       int timeout_ms) {
  if (!ProtectedSocket(path)) return std::nullopt;
  const int fd = socket(AF_UNIX, SOCK_STREAM | SOCK_CLOEXEC, 0);
  if (fd < 0) return std::nullopt;
  const int flags = fcntl(fd, F_GETFL, 0);
  if (flags < 0 || fcntl(fd, F_SETFL, flags | O_NONBLOCK) != 0) {
    close(fd);
    return std::nullopt;
  }
  sockaddr_un address {};
  address.sun_family = AF_UNIX;
  std::strncpy(address.sun_path, path.c_str(), sizeof(address.sun_path) - 1);
  const auto deadline = Clock::now() + std::chrono::milliseconds(timeout_ms);
  if (connect(fd, reinterpret_cast<const sockaddr*>(&address), sizeof(address)) != 0 &&
      (errno != EINPROGRESS || !WaitFor(fd, POLLOUT, deadline))) {
    close(fd);
    return std::nullopt;
  }
  int connect_error = 0;
  socklen_t connect_error_size = sizeof(connect_error);
  if (getsockopt(fd, SOL_SOCKET, SO_ERROR, &connect_error,
                 &connect_error_size) != 0 || connect_error != 0) {
    close(fd);
    return std::nullopt;
  }
  struct ucred peer {};
  socklen_t peer_size = sizeof(peer);
  if (getsockopt(fd, SOL_SOCKET, SO_PEERCRED, &peer, &peer_size) != 0 ||
      peer_size != sizeof(peer) || peer.uid != getuid()) {
    close(fd);
    return std::nullopt;
  }
  std::string framed = request + "\n";
  const bool wrote = WriteAll(fd, framed, deadline);
  SecureClear(&framed);
  if (!wrote) {
    close(fd);
    return std::nullopt;
  }

  if (!WaitFor(fd, POLLIN, deadline)) {
    close(fd);
    return std::nullopt;
  }
  std::string response;
  char buffer[4096];
  while (response.size() < kMaximumResponseBytes) {
    const ssize_t count = read(fd, buffer, sizeof(buffer));
    if (count > 0) {
      response.append(buffer, static_cast<size_t>(count));
      const auto newline = response.find('\n');
      if (newline != std::string::npos) {
        response.resize(newline);
        close(fd);
        return response;
      }
      continue;
    }
    if (count < 0 && errno == EINTR) continue;
    if (count < 0 && (errno == EAGAIN || errno == EWOULDBLOCK) &&
        WaitFor(fd, POLLIN, deadline)) {
      continue;
    }
    break;
  }
  close(fd);
  return std::nullopt;
}

std::string JsonEscape(std::string_view value) {
  std::string escaped;
  escaped.reserve(value.size() + 8);
  for (const unsigned char c : value) {
    switch (c) {
      case '"': escaped += "\\\""; break;
      case '\\': escaped += "\\\\"; break;
      case '\b': escaped += "\\b"; break;
      case '\f': escaped += "\\f"; break;
      case '\n': escaped += "\\n"; break;
      case '\r': escaped += "\\r"; break;
      case '\t': escaped += "\\t"; break;
      default:
        if (c < 0x20) {
          constexpr char hex[] = "0123456789abcdef";
          escaped += "\\u00";
          escaped += hex[c >> 4];
          escaped += hex[c & 0x0f];
        } else {
          escaped.push_back(static_cast<char>(c));
        }
    }
  }
  return escaped;
}

bool ReadSecretLine(std::string* value) {
  if (!value) return false;
  value->clear();
  char character = 0;
  while (std::cin.get(character)) {
    if (character == '\n') break;
    if (value->size() >= kMaximumSecretBytes) return false;
    value->push_back(static_cast<char>(character));
  }
  if (!value->empty() && value->back() == '\r') value->pop_back();
  return !value->empty() && (character == '\n' || std::cin.eof());
}

std::string DirectoryOf(const char* argv0) {
  char resolved[4096]{};
  const auto length = readlink("/proc/self/exe", resolved, sizeof(resolved) - 1);
  if (length > 0) {
    resolved[length] = '\0';
    const std::string executable(resolved);
    const auto slash = executable.find_last_of('/');
    if (slash != std::string::npos) return executable.substr(0, slash);
  }
  if (!argv0 || !*argv0) return {};
  const std::string executable(argv0);
  const auto slash = executable.find_last_of('/');
  return slash == std::string::npos ? std::string{} : executable.substr(0, slash);
}

std::optional<std::string> FindGuiExecutable(const char* argv0) {
  if (const char* override = std::getenv("OSMIUM_GUI_EXECUTABLE"); override &&
      *override && access(override, X_OK) == 0) {
    return std::string(override);
  }
  const auto directory = DirectoryOf(argv0);
  if (!directory.empty()) {
    const auto sibling = directory + "/osmium";
    if (access(sibling.c_str(), X_OK) == 0) return sibling;
  }
  for (const char* candidate : {"/usr/lib/osmium-remote/osmium", "/usr/bin/osmium"}) {
    if (access(candidate, X_OK) == 0) return std::string(candidate);
  }
  return std::nullopt;
}

std::string RequestId();
std::optional<std::string> RequestWithColdStart(const char* argv0,
                                                const std::string& payload);

bool StartGui(const char* argv0) {
  const auto executable = FindGuiExecutable(argv0);
  if (!executable) return false;
  const pid_t child = fork();
  if (child < 0) return false;
  if (child == 0) {
    execl(executable->c_str(), executable->c_str(), static_cast<char*>(nullptr));
    _exit(127);
  }
  return true;
}

bool OpenUri(const char* argv0, const char* uri) {
  std::string payload = "{\"command\":\"open\",\"uri\":\"" +
                        JsonEscape(uri) + "\",\"request_id\":\"" +
                        RequestId() + "\"}";
  const auto response = RequestWithColdStart(argv0, payload);
  SecureClear(&payload);
  return response && response->find("\"ok\":true") != std::string::npos;
}

std::optional<std::string> RequestWithColdStart(const char* argv0,
                                                const std::string& payload) {
  const auto path = RuntimeSocketPath();
  if (!path) return std::nullopt;
  const auto send_once = [&]() -> std::optional<std::string> {
    auto token = ReadAuthToken(*path);
    if (!token) return std::nullopt;
    std::string request = "{\"auth\":\"" + *token + "\",\"payload\":" +
                          payload + "}";
    SecureClear(&*token);
    const int timeout = payload.find("\"factor\":\"email\"") != std::string::npos
                            ? 150000 : kBrokerWaitMs;
    const auto response = SendRequest(*path, request, timeout);
    SecureClear(&request);
    return response;
  };
  if (ProtectedSocket(*path)) {
    if (auto response = send_once()) return response;
    // A protected path may still be a live but temporarily busy broker. Probe
    // before unlinking, then retry the live endpoint without starting another
    // GUI instance.
    if (!RemoveStaleSocket(*path)) {
      const auto deadline = Clock::now() + std::chrono::milliseconds(kBrokerWaitMs);
      while (Clock::now() < deadline) {
        if (auto response = send_once()) return response;
        usleep(100 * 1000);
      }
      return std::nullopt;
    }
  }
  if (!StartGui(argv0)) return std::nullopt;
  const auto deadline = Clock::now() + std::chrono::milliseconds(kBrokerWaitMs);
  while (Clock::now() < deadline) {
    if (ProtectedSocket(*path)) return send_once();
    const auto remaining = std::chrono::duration_cast<std::chrono::milliseconds>(
        deadline - Clock::now()).count();
    usleep(static_cast<useconds_t>(std::min<int64_t>(100, remaining) * 1000));
  }
  return std::nullopt;
}

std::string RequestId() {
  std::array<unsigned char, 16> bytes{};
  try {
    std::random_device random;
    for (auto& byte : bytes) byte = static_cast<unsigned char>(random());
  } catch (...) {
    const auto seed = static_cast<unsigned long long>(getpid()) ^
                      static_cast<unsigned long long>(Clock::now().time_since_epoch().count());
    for (size_t i = 0; i < bytes.size(); ++i) bytes[i] = static_cast<unsigned char>(seed >> ((i % 8) * 8));
  }
  constexpr char hex[] = "0123456789abcdef";
  std::string result;
  result.reserve(bytes.size() * 2);
  for (const auto byte : bytes) {
    result.push_back(hex[byte >> 4]);
    result.push_back(hex[byte & 0x0f]);
  }
  return result;
}

void PrintUsage() {
  std::cerr << "Usage: osmium-remote account --json\n"
            << "       osmium-remote account login-key --key-stdin"
               " [--code-stdin|--email-code-stdin] --accept-agreements --json\n"
            << "       osmium-remote account login-ticket --ticket-stdin --state-stdin"
               " --accept-agreements --json\n";
}

bool IsFailureResponse(const std::string& response) {
  return response.find("\"ok\":false") != std::string::npos ||
         response.find("\"ok\": false") != std::string::npos;
}
}  // namespace

int main(int argc, char** argv) {
  if (argc < 2) {
    // The desktop file launches the broker without a URI for a normal app
    // start.  Keep that path equivalent to launching the GUI binary directly.
    return StartGui(argv[0]) ? 0 : 1;
  }
  const std::string first(argv[1]);
  if (IsOsmiumUri(first)) {
    if (argc != 2 || first.size() > 4096) return 2;
    return OpenUri(argv[0], argv[1]) ? 0 : 1;
  }
  if (first != "account") {
    PrintUsage();
    return 2;
  }

  bool json = false;
  bool login_key = false;
  bool login_ticket = false;
  bool key_stdin = false;
  bool code_stdin = false;
  bool email_code_stdin = false;
  bool ticket_stdin = false;
  bool state_stdin = false;
  bool accept_agreements = false;
  for (int i = 2; i < argc; ++i) {
    const std::string option(argv[i]);
    if (option == "--json") json = true;
    else if (option == "login-key") login_key = true;
    else if (option == "login-ticket") login_ticket = true;
    else if (option == "--key-stdin") key_stdin = true;
    else if (option == "--code-stdin") code_stdin = true;
    else if (option == "--email-code-stdin") email_code_stdin = true;
    else if (option == "--ticket-stdin") ticket_stdin = true;
    else if (option == "--state-stdin") state_stdin = true;
    else if (option == "--accept-agreements") accept_agreements = true;
    else {
      PrintUsage();
      return 2;
    }
  }
  const bool whoami = !login_key && !login_ticket;
  if (!json || (login_key && login_ticket) ||
      (login_key && (!key_stdin || !accept_agreements || ticket_stdin || state_stdin ||
                     (code_stdin && email_code_stdin))) ||
      (login_ticket && (!ticket_stdin || !state_stdin || !accept_agreements ||
                        key_stdin || code_stdin || email_code_stdin)) ||
      (whoami && (key_stdin || code_stdin || email_code_stdin || ticket_stdin ||
                  state_stdin || accept_agreements))) {
    PrintUsage();
    return 2;
  }

  std::string request;
  if (whoami) {
    request = "{\"command\":\"account\",\"json\":true,\"request_id\":\"" +
              RequestId() + "\"}";
  } else if (login_ticket) {
    std::string ticket;
    std::string state;
    if (!ReadSecretLine(&ticket) || !ReadSecretLine(&state)) {
      SecureClear(&ticket);
      SecureClear(&state);
      std::cerr << "login ticket and state must be provided on stdin\n";
      return 2;
    }
    request = "{\"command\":\"account.login-ticket\",\"ticket\":\"" +
              JsonEscape(ticket) + "\",\"state\":\"" + JsonEscape(state) +
              "\",\"json\":true,\"accept_agreements\":true,\"request_id\":\"" +
              RequestId() + "\"}";
    SecureClear(&ticket);
    SecureClear(&state);
  } else {
    std::string key;
    if (!ReadSecretLine(&key)) {
      SecureClear(&key);
      std::cerr << "login key must be provided on stdin\n";
      return 2;
    }
    auto build_request = [&](const std::string& code) {
      std::string payload = "{\"command\":\"account.login-key\",\"login_key\":\"" +
                            JsonEscape(key) + "\",\"code\":\"" + JsonEscape(code) +
                            "\",\"json\":true,\"accept_agreements\":true";
      if (email_code_stdin) payload += ",\"factor\":\"email\"";
      payload += ",\"request_id\":\"" + RequestId() + "\"}";
      return payload;
    };
    if (email_code_stdin) {
      auto start = build_request("");
      const auto result = RequestWithColdStart(argv[0], start);
      SecureClear(&start);
      if (!result || *result != "{\"ok\":true,\"awaiting_email\":true}") {
        SecureClear(&key);
        if (!result) return 1;
        std::cout << *result << '\n';
        return IsFailureResponse(*result) ? 1 : 0;
      }
    }
    std::string code;
    if ((code_stdin || email_code_stdin) && !ReadSecretLine(&code)) {
      SecureClear(&key);
      SecureClear(&code);
      std::cerr << "verification code required on stdin\n";
      return 2;
    }
    request = build_request(code);
    SecureClear(&key);
    SecureClear(&code);
  }

  const auto response = RequestWithColdStart(argv[0], request);
  SecureClear(&request);
  if (!response) {
    std::cerr << "Osmium runtime broker is unavailable\n";
    return 1;
  }
  std::cout << *response << '\n';
  return IsFailureResponse(*response) ? 1 : 0;
}
