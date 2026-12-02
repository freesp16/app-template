// The atlas built into the program. APP_EMBED_ATLAS_0625 (set by src/gui/CMakeLists.txt for the unit's build) names the
// 0.625 atlas file, which the assembler includes as read-only data; registerEmbeddedAtlas() hands it to deck's
// GlyphAtlas (embedded(0.625)). Other builds carry none and load resources/atlas from disk.
#include "gui/EmbeddedAtlas.h"

#include "deck/render/GlyphAtlas.h"

#if defined(APP_EMBED_ATLAS_0625)
asm(".section .rodata\n"
    ".balign 16\n"
    "app_atlas_0625_begin:\n"
    ".incbin \"" APP_EMBED_ATLAS_0625 "\"\n"
    "app_atlas_0625_end:\n"
    ".previous\n");
extern "C" const unsigned char app_atlas_0625_begin[];
extern "C" const unsigned char app_atlas_0625_end[];
#endif

namespace gui
{
void registerEmbeddedAtlas() noexcept
{
#if defined(APP_EMBED_ATLAS_0625)
    deck::render::GlyphAtlas::setEmbedded(0.625f, {app_atlas_0625_begin, app_atlas_0625_end});
#endif
}
} // namespace gui
