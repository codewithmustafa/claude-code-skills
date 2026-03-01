#!/usr/bin/env bash
set -euo pipefail

# show.sh — Display an image in the terminal using Chafa.
# Usage: bash show.sh <image-path>

if [ $# -lt 1 ]; then
  echo "Usage: show.sh <image-path>" >&2
  exit 1
fi

IMAGE_PATH="$1"

if [ ! -f "$IMAGE_PATH" ]; then
  echo "Error: File not found: $IMAGE_PATH" >&2
  exit 1
fi

if ! command -v chafa &>/dev/null; then
  echo "Error: chafa is not installed. Run: brew install chafa" >&2
  exit 1
fi

chafa "$IMAGE_PATH"
