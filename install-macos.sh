#!/bin/zsh
# MacWin — İnteraktif, güncelleme kontrollü macOS Windows Deneyimi Kurucusu
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "============================================================"
echo "  MacWin — macOS için Windows Deneyimi Kurucu (Türkçe)"
echo "============================================================"
echo "Her araç için kurulu sürüm ile en son sürüm karşılaştırılır."
echo "Güncelleme varsa uyarılır; kurulum/güncelleme kararını siz verirsiniz."

"$ROOT_DIR/wtaskbar-tr/install.sh"
"$ROOT_DIR/strata-files/install.sh"
"$ROOT_DIR/rectangle/install.sh"
"$ROOT_DIR/alttab/install.sh"
"$ROOT_DIR/maccy/install.sh"
"$ROOT_DIR/command-x/install.sh"
"$ROOT_DIR/linearmouse/install.sh"
"$ROOT_DIR/keepingyouawake/install.sh"

echo ""
echo "------------------------------------------------------------"
printf "Varsayılan Windows görev çubuğu ve Finder ayarları uygulansın mı? [E/h]: "
read -r ans
if [[ -z "$ans" || "$ans" =~ ^[EeYy]$ ]]; then
    "$ROOT_DIR/windows-ayarlari/apply-windows-defaults.sh"
    if pgrep -x WTaskbar >/dev/null 2>&1; then
        pkill -x WTaskbar || true
        sleep 1
        open "${APP_DIR:-$HOME/Applications}/WTaskbar.app"
    fi
fi

echo ""
echo "============================================================"
echo "  Kurulum tamamlandı!"
echo "  Not: Sistem Ayarları -> Gizlilik ve Güvenlik -> Erişilebilirlik"
echo "  bölümünden WTaskbar, Rectangle, AltTab ve LinearMouse izinlerini açın."
echo "============================================================"
