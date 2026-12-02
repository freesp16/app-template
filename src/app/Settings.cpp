// The template's --help text (the settings themselves are deck::runtime's).
#include "app/Settings.h"

namespace app
{
const char* usage() noexcept
{
    return "usage: " APP_NAME " [--<key>=<value>] ...\n"
           "  or <PREFIX>_<KEY>=<value> in the environment, or key=value lines in <data>/" APP_NAME ".conf\n"
           "  (the command line wins, then the environment, then the file)\n"
           "\n"
           "  audio=0               no audio\n"
           "  audio_device=<id>     the device to open (default: the unit's codec group / the desktop's default)\n"
           "  audio_period=<frames> 256 (default)\n"
           "  audio_outputs=<n>     output channels to open (default all, 12; 10 = MAIN … PHONES, no FILTER SEND)\n"
           "  audio_inputs=<n>      input channels to open (default all, 4: LINE IN, FILTER RETURN; 0 = none)\n"
           "  midi=0                no MIDI ports\n"
           "  tone=1                start with the test tone on\n"
           "  tone_port=<jack>      main | out34 | out56 | out78 | phones (the test tone's jack)\n"
           "  seq=1                 start with the sequencer running\n"
           "  stat=<seconds>        a STAT line in the log every so often (default 10, 0 = never)\n"
           "  render=soft           the software renderer instead of GLES2\n"
           "  run_seconds=<s>       quit after s seconds (smoke tests)\n"
           "  log_level=debug|info|warn|error\n"
           "  log_file=1            also log to <data>/logs/" APP_NAME ".log\n"
           "  platform: panel=0, strip=0, brightness=<0..1>, fb_device=<path>, data_dir=<dir>\n";
}
} // namespace app
