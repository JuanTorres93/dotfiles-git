#!/usr/bin/env bash

convertAllImagesInDirectoryToWebp() {
    local directory="${1:-.}"

    find "$directory" -type f \( \
        -iname "*.jpg" -o \
        -iname "*.jpeg" -o \
        -iname "*.png" -o \
        -iname "*.gif" -o \
        -iname "*.bmp" -o \
        -iname "*.tiff" -o \
        -iname "*.tif" \
        \) -print0 |
    while IFS= read -r -d '' image; do
        local output="${image%.*}.webp"

        if magick "$image" "$output"; then
            rm "$image"
            echo "Converted: $image -> $output"
        else
            echo "Failed: $image" >&2
        fi
    done
}

convertAllImagesInDirectoryToWebp "$@"