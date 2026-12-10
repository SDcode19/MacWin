#!/bin/zsh
# Maccy — Windows Win+V tarzı pano geçmişi
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="p0deje/Maccy"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Maccy (Windows Win+V Pano Geçmişi)" "Maccy.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^Maccy\.app\.zip$')"
    install_app_from_zip "$ZIP_URL" "Maccy.app"
    open "$APP_DIR/Maccy.app"
fi
