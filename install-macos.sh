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
"$ROOT_DIR/maccy/install.sh"
"$ROOT_DIR/linearmouse/install.sh"
"$ROOT_DIR/keepingyouawake/install.sh"
"$ROOT_DIR/swiftquit/install.sh"
"$ROOT_DIR/finetune/install.sh"
"$ROOT_DIR/pearcleaner/install.sh"
"$ROOT_DIR/ice/install.sh"
"$ROOT_DIR/stats/install.sh"
"$ROOT_DIR/monitorcontrol/install.sh"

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
echo "  Not: WTaskbar, Rectangle ve LinearMouse için"
echo "  Erişilebilirlik iznini 1 kez açmanız gerekir."
echo "============================================================"
printf "Erişilebilirlik ayar ekranı şimdi açılsın mı? [E/h]: "
read -r open_acc
if [[ -z "$open_acc" || "$open_acc" =~ ^[EeYy]$ ]]; then
    open "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
fi
