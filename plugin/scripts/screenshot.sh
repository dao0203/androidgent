#!/bin/bash

# Script to capture Android device screenshot and resize to within 2000px
# Usage: ./screenshot.sh [output_file_path]
# Example: ./screenshot.sh /tmp/screen.png
#
# Supported platforms:
#   - macOS: uses sips (built-in)
#   - Linux: uses ImageMagick (convert command)

set -e

OUTPUT_PATH="${1:-/tmp/screenshot.png}"
TMP_RAW="/tmp/screen_raw_$$.png"
MAX_DIM=2000

# Detect OS and set appropriate image processing commands
detect_platform() {
    case "$(uname -s)" in
        Darwin)
            echo "macos"
            ;;
        Linux)
            echo "linux"
            ;;
        *)
            echo "unsupported"
            ;;
    esac
}

# Get image dimensions based on platform
get_dimensions() {
    local image="$1"
    local platform="$2"

    if [ "$platform" = "macos" ]; then
        width=$(sips -g pixelWidth "$image" | tail -1 | awk '{print $2}')
        height=$(sips -g pixelHeight "$image" | tail -1 | awk '{print $2}')
    elif [ "$platform" = "linux" ]; then
        if ! command -v identify &> /dev/null; then
            echo "Error: ImageMagick is not installed. Please install it with: sudo apt install imagemagick" >&2
            exit 1
        fi
        dimensions=$(identify -format "%w %h" "$image")
        width=$(echo "$dimensions" | awk '{print $1}')
        height=$(echo "$dimensions" | awk '{print $2}')
    fi

    echo "$width $height"
}

# Resize image based on platform
resize_image() {
    local input="$1"
    local output="$2"
    local target_dim="$3"
    local dimension="$4"  # "width" or "height"
    local platform="$5"

    if [ "$platform" = "macos" ]; then
        if [ "$dimension" = "height" ]; then
            sips --resampleHeight "$target_dim" "$input" --out "$output" > /dev/null
        else
            sips --resampleWidth "$target_dim" "$input" --out "$output" > /dev/null
        fi
    elif [ "$platform" = "linux" ]; then
        if ! command -v convert &> /dev/null; then
            echo "Error: ImageMagick is not installed. Please install it with: sudo apt install imagemagick" >&2
            exit 1
        fi
        if [ "$dimension" = "height" ]; then
            convert "$input" -resize "x${target_dim}" "$output"
        else
            convert "$input" -resize "${target_dim}x" "$output"
        fi
    fi
}

# Main script
PLATFORM=$(detect_platform)

if [ "$PLATFORM" = "unsupported" ]; then
    echo "Error: Unsupported platform. This script supports macOS and Linux only." >&2
    exit 1
fi

echo "Platform: $PLATFORM"

# Capture screenshot
adb exec-out screencap -p > "$TMP_RAW"

# Get image dimensions
dims=$(get_dimensions "$TMP_RAW" "$PLATFORM")
width=$(echo "$dims" | awk '{print $1}')
height=$(echo "$dims" | awk '{print $2}')

echo "Original: ${width}x${height}"

# Resize if the largest dimension exceeds 2000px
if [ "$width" -gt "$MAX_DIM" ] || [ "$height" -gt "$MAX_DIM" ]; then
    if [ "$height" -gt "$width" ]; then
        resize_image "$TMP_RAW" "$OUTPUT_PATH" "$MAX_DIM" "height" "$PLATFORM"
    else
        resize_image "$TMP_RAW" "$OUTPUT_PATH" "$MAX_DIM" "width" "$PLATFORM"
    fi
    # Get resized dimensions
    new_dims=$(get_dimensions "$OUTPUT_PATH" "$PLATFORM")
    new_width=$(echo "$new_dims" | awk '{print $1}')
    new_height=$(echo "$new_dims" | awk '{print $2}')
    echo "Scaled: ${new_width}x${new_height}"
else
    cp "$TMP_RAW" "$OUTPUT_PATH"
    echo "No scaling needed"
fi

# Remove temporary file
rm -f "$TMP_RAW"

echo "Saved: $OUTPUT_PATH"
