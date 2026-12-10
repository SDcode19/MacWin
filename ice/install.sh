#!/bin/zsh
# Ice — Windows sistem tepsisi benzeri menü çubuğu yöneticisi (+ Türkçe yama)
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="jordanbaird/Ice"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Ice (Menü Çubuğu Yöneticisi + TR Yama)" "Ice.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^Ice\.zip$')"
    install_app_from_zip "$ZIP_URL" "Ice.app"
    apply_tr_patch "Ice.app" "$SCRIPT_DIR/tr.lproj/Localizable.strings"
    open "$APP_DIR/Ice.app"
fi
