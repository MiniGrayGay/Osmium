#pragma once

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

bool OpenFeedbackWindow(GtkWindow* parent, FlMethodCall* call, const char* title, const char* ticket,
                        bool mine, FlValue* payload);
void CloseFeedbackWindow(GtkWindow* parent);
