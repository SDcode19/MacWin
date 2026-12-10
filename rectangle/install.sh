#!/bin/zsh
# Rectangle — Windows ekran bölme / Snap aracı
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="rxhanson/Rectangle"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Rectangle (Windows Ekran Bölme / Snap)" "Rectangle.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^Rectangle.*\.zip$')"
    install_app_from_zip "$ZIP_URL" "Rectangle.app"
    open "$APP_DIR/Rectangle.app"
fi
