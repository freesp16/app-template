# app: the program — settings, the platform, the frame loop, the demo's behaviour, the boot menu's standby handoff
# (deck::bootmenu) — and the app-info note the boot menu reads (name, version, id, icon) without running it.

add_executable(${APP_NAME}
    Demo.cpp
    Gui.cpp
    Main.cpp
    Settings.cpp)
target_link_libraries(${APP_NAME} PRIVATE app::gui app::midi app::surface app::engine deck::platform deck::board
                                          deck::bootmenu deck::hal deck::base)
app_target_defaults(${APP_NAME})
deck_app_info(${APP_NAME} NAME ${APP_DISPLAY_NAME} VERSION ${APP_VERSION} ID ${APP_ID}
              ICON ${PROJECT_SOURCE_DIR}/resources/icons/app-icon.png)
target_compile_definitions(${APP_NAME} PRIVATE APP_DISPLAY_NAME="${APP_DISPLAY_NAME}" APP_ID="${APP_ID}"
                                               APP_VERSION="${APP_VERSION}")
deck_deliverable(${APP_NAME})
