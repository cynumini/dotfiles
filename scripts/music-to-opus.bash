#!/usr/bin/env bash

process () {
  local input="$1"
  local output="${input%.*}.opus"
  opusenc --bitrate 128 "$input" "$output"
  gio trash "$input"
}

ffmpeg-process () {
  local input="$1"
  local output="${input%.*}.opus"
  ffmpeg -i "$input" -c:a libopus -b:a 128k "$output"
  gio trash "$input"
}

export -f process
export -f ffmpeg-process

find -iname *.flac -exec bash -c 'process "$0"' {} \;
find -iname *.webm -exec bash -c 'process "$0"' {} \;
find -iname *.mp4 -exec bash -c 'process "$0"' {} \;
find -iname *.mp3 -exec bash -c 'ffmpeg-process "$0"' {} \;
find -iname *.m4a -exec bash -c 'ffmpeg-process "$0"' {} \;
