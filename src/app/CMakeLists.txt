# app: the program — settings, the platform, the frame loop, the demo's behaviour, the boot menu's standby handoff
# (deck::bootmenu) — and what the platform ships (deck_add_app: on the SP-16 the app-info note the boot menu reads
# without running it, and the deliverable; on linux an AppDir target).

deck_add_app(${APP_NAME} NAME ${APP_DISPLAY_NAME} VERSION ${APP_VERSION} ID ${APP_ID}
             ICON ${PROJECT_SOURCE_DIR}/resources/icons/app-icon.png
             SOURCES Demo.cpp Gui.cpp Main.cpp Settings.cpp)
target_link_libraries(${APP_NAME} PRIVATE app::gui app::midi app::surface app::engine deck::bootmenu)
app_target_defaults(${APP_NAME})
target_compile_definitions(${APP_NAME} PRIVATE APP_DISPLAY_NAME="${APP_DISPLAY_NAME}" APP_ID="${APP_ID}"
                                               APP_VERSION="${APP_VERSION}")
