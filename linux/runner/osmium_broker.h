#pragma once

#include <flutter_linux/flutter_linux.h>
#include <gio/gio.h>

#include <map>
#include <memory>
#include <set>
#include <string>
#include <vector>

// A per-user, local-only broker used by the Linux CLI.  The broker never logs
// request contents.  In particular, login keys and verification codes remain
// in memory while they are forwarded to the Flutter engine over the local
// binary messenger.
class OsmiumBroker final {
 public:
  explicit OsmiumBroker(GApplication* application);
  ~OsmiumBroker();

  OsmiumBroker(const OsmiumBroker&) = delete;
  OsmiumBroker& operator=(const OsmiumBroker&) = delete;

  bool Start();
  void Stop();

  // The Flutter view is created after GApplication startup.  Requests received
  // before this call are held in memory and dispatched once the channel is
  // attached.
  void SetFlutterChannel(FlMethodChannel* channel);
  void SetFlutterReady();
  void ClearFlutterChannel();

  const std::string& socket_path() const { return socket_path_; }

  static std::string RuntimeSocketPath();
  static std::string RuntimeAuthPathForSocket(const std::string& socket_path);

 private:
  struct Client;
  struct Lifetime;
  struct CachedResponse;
  struct ReadState;
  struct FlutterRequest;

  static gboolean OnIncoming(GSocketService* service,
                             GSocketConnection* connection,
                             GObject* source_object,
                             gpointer user_data);
  static void OnRead(GObject* source_object, GAsyncResult* result,
                     gpointer user_data);
  static void OnFlutterReply(GObject* source_object,
                             GAsyncResult* result,
                             gpointer user_data);

  void Dispatch(Client* client);
  void DispatchAuthenticated(Client* client);
  void Complete(Client* client, const std::string& response);
  void PruneCompletedRequests();
  bool WriteAuthFile();
  static bool IsValidAuthFile(const std::string& path);
  static void Reply(Client* client, const std::string& response);
  static bool IsPeerAllowed(GSocketConnection* connection);

  GApplication* application_ = nullptr;
  GSocketService* service_ = nullptr;
  FlMethodChannel* flutter_channel_ = nullptr;
  bool flutter_ready_ = false;
  std::string socket_path_;
  std::string auth_path_;
  std::string auth_token_;
  std::vector<Client*> pending_;
  std::set<std::string> in_flight_requests_;
  std::map<std::string, CachedResponse> completed_requests_;
  std::shared_ptr<Lifetime> lifetime_;
};
