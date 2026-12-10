#!/bin/zsh
# FineTune — Windows Ses Karıştırıcısı benzeri uygulama bazlı ses kontrolü (+ Türkçe yama)
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="ronitsingh10/FineTune"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "FineTune (Windows Ses Karıştırıcısı + TR Yama)" "FineTune.app" "$LATEST"; then
    DMG_URL="$(github_latest_asset_url "$REPO" '^FineTune\.dmg$')"
    install_app_from_dmg "$DMG_URL" "FineTune.app"
    apply_tr_patch "FineTune.app" "$SCRIPT_DIR/tr.lproj/Localizable.strings"
    open "$APP_DIR/FineTune.app"
fi
