#!/usr/bin/env bash
set -euo pipefail

ARCHIVE_FILE="$1"
zstd -d "$ARCHIVE_FILE" -o - | nix-store --import
