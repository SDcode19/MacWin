#!/bin/zsh
# WTaskbar + Finder + macOS pencere ayarlarını varsayılan Windows 10 deneyimine getirir.
set -euo pipefail

APP_DIR="${APP_DIR:-$HOME/Applications}"

echo "==> WTaskbar varsayılan Windows 10 düzeni uygulanıyor..."
defaults write dev.oleg.wtaskbar theme -string win10
defaults write dev.oleg.wtaskbar autoHide -bool false
defaults write dev.oleg.wtaskbar fitMaximized -bool true
defaults write dev.oleg.wtaskbar showInFullScreen -bool true
defaults write dev.oleg.wtaskbar smallButtons -bool false
defaults write dev.oleg.wtaskbar combine -string always
defaults write dev.oleg.wtaskbar activeClick -string minimize
defaults write dev.oleg.wtaskbar search -string box
defaults write dev.oleg.wtaskbar showTaskView -bool true
defaults write dev.oleg.wtaskbar showLanguage -bool true
defaults write dev.oleg.wtaskbar showVolume -bool true
defaults write dev.oleg.wtaskbar showDate -bool true
defaults write dev.oleg.wtaskbar showSeconds -bool false
defaults write dev.oleg.wtaskbar showDesktopButton -bool true
defaults write dev.oleg.wtaskbar windowsFont -bool true
defaults write dev.oleg.wtaskbar currentDesktopOnly -bool true
defaults write dev.oleg.wtaskbar allDisplays -bool true
defaults write dev.oleg.wtaskbar buttonsOn -string all
defaults write dev.oleg.wtaskbar hideDock -bool true
defaults write dev.oleg.wtaskbar pinToAllSpaces -bool true
defaults write dev.oleg.wtaskbar startHotKey -bool true

PINS=()
[[ -d "$APP_DIR/Strata.app" ]] && PINS+=("$APP_DIR/Strata.app")
if [[ -d "/Applications/Google Chrome.app" ]]; then
    PINS+=("/Applications/Google Chrome.app")
else
    PINS+=("/Applications/Safari.app")
fi
PINS+=("/System/Applications/Utilities/Terminal.app")
defaults write dev.oleg.wtaskbar taskbarPins -array "${PINS[@]}"

echo "==> Finder ve pencere ayarları Windows'a yaklaştırılıyor..."
# Klasörler her zaman üstte
defaults write com.apple.finder _FXSortFoldersFirst -bool true
# Yol çubuğu ve durum çubuğu açık
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
# Tüm dosya uzantılarını göster
defaults write NSGlobalDomain AppleShowAllExtensions -bool true
# Pencere başlık çubuğuna çift tıklayınca ekranı doldur (Maximize)
defaults write NSGlobalDomain AppleActionOnDoubleClick -string "Maximize"

echo "==> Tüm MacWin araçlarında otomatik güncelleme ve çökme raporu ağ çağrıları kapatılıyor..."
for bid in dev.oleg.wtaskbar dev.strata.app com.knollsoft.Rectangle com.lwouis.alt-tab-macos org.p0deje.Maccy com.lujjjh.LinearMouse info.marcel-dierkes.KeepingYouAwake; do
    defaults write "$bid" SUEnableAutomaticChecks -bool false
    defaults write "$bid" SUAutomaticallyUpdate -bool false
    defaults write "$bid" SUSendProfileInfo -bool false
done
defaults write com.lwouis.alt-tab-macos crashPolicy -string "0"
defaults write com.lwouis.alt-tab-macos updatePolicy -string "0"

echo "✓ Windows görev çubuğu, Finder, pencere ve çevrimdışı gizlilik ayarları uygulandı."
echo "  (Finder ayarlarının hemen yansıması için: killall Finder)"
