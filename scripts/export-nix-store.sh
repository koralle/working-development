#!/usr/bin/env bash
set -euo pipefail

RESULT=$(nix build .#homeConfigurations."ubuntu@wsl2".activationPackage --print-out-paths)
STORE_PATHS=$(nix-store --query --requisites "$RESULT")
nix-store --export $STORE_PATHS > nix-store-export
