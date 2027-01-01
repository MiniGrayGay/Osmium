#pragma once

#include <flutter_linux/flutter_linux.h>
#include <gtk/gtk.h>

bool OpenFeedbackWindow(GtkWindow* parent, FlMethodCall* call, const char* title, const char* ticket,
                        const char* target, FlValue* payload, const char* language);
void CloseFeedbackWindow(GtkWindow* parent);
