#!/bin/zsh
# Pearcleaner — Program Ekle/Kaldır benzeri temiz uygulama kaldırıcı (yerleşik Türkçe)
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="alienator88/Pearcleaner"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Pearcleaner (Temiz Uygulama Kaldırıcı)" "Pearcleaner.app" "$LATEST"; then
    if [[ "$(uname -m)" == "arm64" ]]; then
        ZIP_URL="$(github_latest_asset_url "$REPO" '^Pearcleaner-arm\.zip$')"
    else
        ZIP_URL="$(github_latest_asset_url "$REPO" '^Pearcleaner-intel\.zip$')"
    fi
    [[ -z "$ZIP_URL" ]] && ZIP_URL="$(github_latest_asset_url "$REPO" '^Pearcleaner\.zip$')"
    install_app_from_zip "$ZIP_URL" "Pearcleaner.app"
    open "$APP_DIR/Pearcleaner.app"
fi
