cmake_minimum_required(VERSION 3.25)

# ---- Your app's identity: change these four lines ------------------------------------------------------------------
# NAME: the executable, the boot menu's app id, the data folder on the stick (<NAME>-data) and the settings prefix
# (<NAME>_<KEY> in upper case, '-' → '_'). DISPLAY_NAME (≤ 47 bytes), ID (≤ 39) and VERSION (≤ 23) are what the boot
# menu shows, read from the binary.
set(APP_NAME "app-template")
set(APP_DISPLAY_NAME "App Template")
set(APP_ID "org.freesp16.app-template")
set(APP_VERSION "2.0.2")

# The SP-16 app template, on deck (the hardware, board and OS layer: cmake/Deck.cmake). The SP-16 build runs in the
# toolchain container (deck's toolchains/sp16/sp16-armel.cmake, scripts/build-unit.sh); the same app also builds for the
# Linux desktop and headless (APP_PLATFORM, presets linux / headless).
project(${APP_NAME} VERSION ${APP_VERSION} LANGUAGES C CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF) # plain ISO C++; also keeps the GNU `linux` macro undefined
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
if(NOT CMAKE_BUILD_TYPE)
    set(CMAKE_BUILD_TYPE Release)
endif()

set(APP_PLATFORM "" CACHE STRING "sp16 | linux | headless; empty = from the toolchain (sp16) or the host (linux)")
option(APP_RT_CHECKS "Abort on allocation from a real-time thread (debug allocator hook)" OFF)
option(APP_WERROR "Treat warnings as errors" ON)

include(cmake/Deck.cmake)  # deck: deck::platform, deck::board, deck_app_info(), deck_deliverable() (the program in out/)
include(cmake/Flags.cmake) # app_target_defaults(), app_module()

add_subdirectory(src)
