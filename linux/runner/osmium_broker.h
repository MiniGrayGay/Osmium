#pragma once

#include <flutter_linux/flutter_linux.h>
#include <gio/gio.h>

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
  void ClearFlutterChannel();

  const std::string& socket_path() const { return socket_path_; }

  static std::string RuntimeSocketPath();

 private:
  struct Client;

  static gboolean OnIncoming(GSocketService* service,
                             GSocketConnection* connection,
                             GObject* source_object,
                             gpointer user_data);
  static void OnFlutterReply(GObject* source_object,
                             GAsyncResult* result,
                             gpointer user_data);

  void Dispatch(Client* client);
  static void Reply(Client* client, const std::string& response);
  static bool IsPeerAllowed(GSocketConnection* connection);

  GApplication* application_ = nullptr;
  GSocketService* service_ = nullptr;
  FlMethodChannel* flutter_channel_ = nullptr;
  std::string socket_path_;
  std::vector<Client*> pending_;
};
