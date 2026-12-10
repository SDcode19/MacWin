#!/bin/zsh
# KeepingYouAwake — Amphetamine yerine tek tıkla uyanık tutma (açık kaynak, yerleşik Türkçe)
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="newmarcel/KeepingYouAwake"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "KeepingYouAwake (Tek Tıkla Uykuyu Engelle)" "KeepingYouAwake.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^KeepingYouAwake-.*\.zip$')"
    install_app_from_zip "$ZIP_URL" "KeepingYouAwake.app"
    open "$APP_DIR/KeepingYouAwake.app"
fi
