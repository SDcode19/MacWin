#!/bin/zsh
# MonitorControl — Harici monitör parlaklık ve ses kontrolü (yerleşik Türkçe)
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="MonitorControl/MonitorControl"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "MonitorControl (Harici Monitör Parlaklık/Ses)" "MonitorControl.app" "$LATEST"; then
    DMG_URL="$(github_latest_asset_url "$REPO" '^MonitorControl.*\.dmg$')"
    install_app_from_dmg "$DMG_URL" "MonitorControl.app"
    open "$APP_DIR/MonitorControl.app"
fi
