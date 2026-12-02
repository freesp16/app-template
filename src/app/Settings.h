// Program settings: key=value pairs from the command line, the environment and the settings file, in that order of
// precedence. The same map is handed to the platform (hal::PlatformSettings).
//
//   app-template [--<key>=<value> | <key>=<value>] …
//
// Environment: <PREFIX>_<KEY>=value is the setting <key>. Started by the boot menu (github.com/freesp16/bootmenu,
// docs/apps.md) the prefix is the one the menu makes of the app's id (BOOTMENU_APP_ID: "app-template" →
// APP_TEMPLATE_), and the menu exports the key=value lines of <stick>/<id>.conf with it. Without the menu the prefix
// comes from the program's name.
// Settings file: <data>/<name>.conf (the unit: /root/data/<id>/app-template.conf), one key=value per line, '#' starts
// a comment. The merging is deck's (deck/runtime/Settings.h).
#pragma once

#include "deck/runtime/Settings.h"

namespace app
{
using deck::runtime::environmentPrefix;
using deck::runtime::get;
using deck::runtime::getNumber;
using deck::runtime::mergeAppEnvironment;
using deck::runtime::mergeConfigFile;
using deck::runtime::mergeConfigText;
using deck::runtime::mergeEnvironment;
using deck::runtime::parseCommandLine;

// The template's --help text.
const char* usage() noexcept;
} // namespace app
