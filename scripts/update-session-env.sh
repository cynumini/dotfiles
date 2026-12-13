#!/usr/bin/env sh

env | grep -E '^(DBUS_SESSION_BUS_ADDRESS|WAYLAND_DISPLAY|XDG_RUNTIME_DIR)=' \
    > "$HOME/.session-env"
