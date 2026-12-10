#!/bin/zsh
# Stats — Menü çubuğunda canlı CPU, RAM, Disk, Ağ ve Pil göstergesi (yerleşik Türkçe)
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="exelban/stats"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Stats (Görev Yöneticisi Sistem Göstergesi)" "Stats.app" "$LATEST"; then
    DMG_URL="$(github_latest_asset_url "$REPO" '^Stats\.dmg$')"
    install_app_from_dmg "$DMG_URL" "Stats.app"
    open "$APP_DIR/Stats.app"
fi
