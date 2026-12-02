# midi: the byte-stream parser (deck::midi, from deck) and the app's port set (Ports: hot-plug, reader threads, send to all).
app_module(midi
    SOURCES Ports.cpp
    DEPS app::engine deck::hal deck::board deck::midi deck::base)
