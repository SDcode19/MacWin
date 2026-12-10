#!/bin/zsh
# AltTab — Windows Alt+Tab pencere önizleme ve geçişi
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="lwouis/alt-tab-macos"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "AltTab (Windows Alt+Tab Pencere Önizleme)" "AltTab.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^AltTab-[0-9].*\.zip$')"
    install_app_from_zip "$ZIP_URL" "AltTab.app"
    open "$APP_DIR/AltTab.app"
fi
