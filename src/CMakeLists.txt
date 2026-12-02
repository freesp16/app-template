# The layers of src/ (README.md, "Architecture"), on deck (deck::base, deck::hal, deck::board, deck::platform): core
# (the instrument's limits and index types, headers only) → midi, surface, engine, gui → app. Each is a static library app::<name> (cmake/Flags.cmake app_module); app/ links them into the program.
find_package(Threads REQUIRED)
find_package(PkgConfig REQUIRED)
find_package(Python3 3.8 REQUIRED COMPONENTS Interpreter) # the generators in tools/gen

add_subdirectory(midi)
add_subdirectory(surface)
add_subdirectory(engine)
add_subdirectory(gui)
add_subdirectory(app)
