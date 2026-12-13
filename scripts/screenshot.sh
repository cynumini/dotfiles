#!/usr/bin/sh

source "$HOME/.session-env"
export DBUS_SESSION_BUS_ADDRESS WAYLAND_DISPLAY XDG_RUNTIME_DIR

DIR=$HOME/pictures/screenshots/$(date +"%Y-%m")
FILE=$DIR/$(date +"%FT%H_%M_%S").avif
mkdir -p $DIR
spectacle -fnbo $FILE

# FILE_PNG=$DIR/$(date +"%FT%H_%M_%S").png
# grim $FILE_PNG
# magick $FILE_PNG $FILE_AVIF
# rm $FILE_PNG
