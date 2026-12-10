#!/bin/zsh
# WTaskbar (Türkçe) — Yerel derleme + upstream güncelleme kontrolü + ad-hoc imza
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ROOT_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
source "$ROOT_DIR/lib/common.sh"

LOCAL_VER="0.23"
UPSTREAM_VER="$(github_latest_tag "opewix/wtaskbar" 2>/dev/null || echo "v$LOCAL_VER")"
UPSTREAM_NORM="$(normalize_ver "$UPSTREAM_VER")"

if [[ "$UPSTREAM_NORM" != "$LOCAL_VER" ]]; then
    echo ""
    echo "UYARI: Upstream opewix/wtaskbar yeni sürüm yayınlamış (v$UPSTREAM_NORM > yerel Türkçe v$LOCAL_VER)."
    echo "       Yerel Türkçe derleme v$LOCAL_VER üzerinden devam eder."
fi

if confirm_install_or_update "WTaskbar Türkçe (Windows Görev Çubuğu + Başlat)" "WTaskbar.app" "v${LOCAL_VER}"; then
    (
        cd "$SCRIPT_DIR"
        ./scripts/bundle.sh
    )
    pkill -x WTaskbar 2>/dev/null || true
    sleep 1
    rm -rf "$APP_DIR/WTaskbar.app"
    cp -R "$SCRIPT_DIR/build/WTaskbar.app" "$APP_DIR/WTaskbar.app"
    xattr -dr com.apple.quarantine "$APP_DIR/WTaskbar.app" 2>/dev/null || true
    codesign --verify --deep --strict "$APP_DIR/WTaskbar.app" && echo "  ✓ İmza doğrulandı."
    open "$APP_DIR/WTaskbar.app"
    echo "  ✓ Kuruldu: $APP_DIR/WTaskbar.app"
fi
