#!/bin/zsh
# LinearMouse — Harici farede Windows kaydırma yönü ve ivmesiz imleç
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="linearmouse/linearmouse"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "LinearMouse (Harici Fare Windows Kaydırma)" "LinearMouse.app" "$LATEST"; then
    DMG_URL="$(github_latest_asset_url "$REPO" '^LinearMouse\.dmg$')"
    install_app_from_dmg "$DMG_URL" "LinearMouse.app"
    open "$APP_DIR/LinearMouse.app"
fi
