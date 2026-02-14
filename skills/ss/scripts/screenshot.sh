#!/bin/bash
set -euo pipefail

DIR="/tmp/claude-screenshots"
FILE="$DIR/latest.png"

mkdir -p "$DIR"
xcrun simctl io booted screenshot "$FILE" 2>/dev/null

echo "$FILE"
