#!/bin/zsh
# Swift Quit — Son pencere kapanınca uygulamayı gerçekten kapatır (+ Türkçe yama)
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="onebadidea/swiftquit"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Swift Quit (X ile Gerçek Kapatma + TR Yama)" "Swift Quit.app" "$LATEST"; then
    ZIP_URL="$(github_latest_asset_url "$REPO" '^Swift\.Quit\.zip$')"
    install_app_from_zip "$ZIP_URL" "Swift Quit.app"
    apply_tr_patch "Swift Quit.app" "$SCRIPT_DIR/tr.lproj/Localizable.strings"
    open "$APP_DIR/Swift Quit.app"
fi
