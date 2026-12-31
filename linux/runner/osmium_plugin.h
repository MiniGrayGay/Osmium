#pragma once

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

#include "osmium_broker.h"

// Queues a validated osmium:// URI until the Flutter engine has subscribed to
// the deep-links EventChannel.  This is also used by GApplication::open and by
// the cold-start command-line path.
void QueueOsmiumDeepLink(const char* uri);

// Returns and removes the oldest URI that has not been delivered to a running
// EventChannel listener.  The method channel uses this for cold-start races.
const char* TakeOsmiumPendingDeepLink();

void RegisterOsmiumPlugin(FlView* view, GtkWindow* window,
                          OsmiumBroker* broker = nullptr);
