# deck: the hardware, board and OS layer the app runs on (base, the OS boundary, hal, the SP-16 board, the platforms),
# a CMake package of its own. The app's options become deck's before it is added.
#
#   -DFETCHCONTENT_SOURCE_DIR_DECK=<checkout>   build against a local deck (default: ../deck next to this checkout)
#   DECK_GIT_TAG                                the deck release fetched otherwise
include(FetchContent)

if(APP_PLATFORM)
    set(DECK_PLATFORM "${APP_PLATFORM}" CACHE STRING "" FORCE)
endif()
set(DECK_RT_CHECKS ${APP_RT_CHECKS} CACHE BOOL "" FORCE)
set(DECK_WERROR ${APP_WERROR} CACHE BOOL "" FORCE)

# The program for the stick goes to out/<name>; a desktop or headless build to out/<build folder>/<name>.
if(NOT DEFINED CACHE{DECK_DELIVERABLES_DIR})
    if(DECK_PLATFORM STREQUAL "sp16")
        set(DECK_DELIVERABLES_DIR "${PROJECT_SOURCE_DIR}/out" CACHE PATH "Where the build copies the program")
    else()
        get_filename_component(build_name "${CMAKE_BINARY_DIR}" NAME)
        set(DECK_DELIVERABLES_DIR "${PROJECT_SOURCE_DIR}/out/${build_name}" CACHE PATH "Where the build copies the program")
    endif()
endif()

set(DECK_GIT_TAG "main" CACHE STRING "The deck release (git tag or commit) fetched when no local checkout is given")
if(NOT FETCHCONTENT_SOURCE_DIR_DECK AND EXISTS "${PROJECT_SOURCE_DIR}/../deck/CMakeLists.txt")
    get_filename_component(sibling "${PROJECT_SOURCE_DIR}/../deck" ABSOLUTE)
    set(FETCHCONTENT_SOURCE_DIR_DECK "${sibling}" CACHE PATH "A local deck checkout" FORCE)
endif()
FetchContent_Declare(deck
    GIT_REPOSITORY https://github.com/freesp16/deck.git
    GIT_TAG ${DECK_GIT_TAG})
FetchContent_MakeAvailable(deck)
message(STATUS "${PROJECT_NAME}: deck from ${deck_SOURCE_DIR}, platform ${DECK_PLATFORM}")
