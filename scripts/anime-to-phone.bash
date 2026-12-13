#!/usr/bin/env bash

OUTPUT="$HOME/videos/phone"
mkdir -p "$OUTPUT"

shopt -s nullglob

for video in *.mkv *.mp4 *.webm; do
    [[ -f "$video" ]] || continue

    stem="${video%.*}"
    subtitle="${stem}.srt"
    output="$OUTPUT/${stem}.mkv"

    if [[ -f "$subtitle" ]]; then
        echo "Converting with external Japanese subtitles: $video"
        ffmpeg -i "$video" -i "$subtitle" -map 0:v:0 -map '0:a?' -map 1:0 -c:v libx264 -pix_fmt yuv420p \
               -vf "scale=-2:720" -c:a copy -c:s srt -metadata:s:s:0 language=jpn -metadata:s:s:0 \
               title="Japanese" "$output"
    else
        echo "Converting without external subtitles: $video"
        ffmpeg -i "$video" -map 0 -c:v libx264 -pix_fmt yuv420p -vf "scale=-2:720" -c:a copy -c:s copy \
               "$output"
    fi
done

echo "All conversions finished."
