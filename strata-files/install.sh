#!/bin/zsh
# Strata Files — Yerel Türkçe dosya gezgini (SHA-256 doğrulamalı)
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

REPO="cristipufu/strata-files"
LATEST="$(github_latest_tag "$REPO")"

if confirm_install_or_update "Strata Files (Dosya Gezgini)" "Strata.app" "$LATEST"; then
    ZIP_URL="https://github.com/${REPO}/releases/download/${LATEST}/Strata.zip"
    SHA_URL="https://github.com/${REPO}/releases/download/${LATEST}/SHA256SUMS.txt"
    EXPECTED_SHA="$(curl -fsSL "$SHA_URL" | grep 'Strata.zip' | awk '{print $1}')"
    install_app_from_zip "$ZIP_URL" "Strata.app" "$EXPECTED_SHA"
    open "$APP_DIR/Strata.app"
fi
