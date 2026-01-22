#!/usr/bin/env bash
set -euo pipefail

# WSL2用Nix環境セットアップスクリプト

# Nixのインストール確認
if ! command -v nix &> /dev/null; then
    curl -L https://install.determinate.systems/nix | sh -s -- install
fi

# リリースのダウンロード
gh release view --json assets -q '.assets[].browser_download_url' | grep '\.zst$' | head -1 | xargs curl -L -o nix-store-export.zst

# Nix storeをインポート
bash ./scripts/import-nix-store.sh nix-store-export.zst

# Home Managerをアクティベート
nix run home-manager -- switch --flake .#ubuntu@wsl2

rm nix-store-export.zst
