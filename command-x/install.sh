#!/bin/zsh
# Command X — Finder'da gerçek Cmd+X ile dosya kes-yapıştır
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

PAGE_HTML="$(curl -fsSL "https://sindresorhus.com/command-x")"
ZIP_URL="$(echo "$PAGE_HTML" | grep -oE 'https://[^"'\'' ]*Command-X-[0-9.]+[^"'\'' ]*\.zip' | head -n 1)"
LATEST="$(echo "$ZIP_URL" | sed -E 's/.*Command-X-([0-9.]+).*/\1/')"

if [[ -z "$ZIP_URL" ]]; then
    echo "Command X doğrudan ZIP linki bulunamadı. App Store: https://apps.apple.com/app/id6448461551"
    exit 0
fi

if confirm_install_or_update "Command X (Finder Cmd+X Kes-Yapıştır)" "Command X.app" "v${LATEST}"; then
    install_app_from_zip "$ZIP_URL" "Command X.app"
    open "$APP_DIR/Command X.app"
fi
