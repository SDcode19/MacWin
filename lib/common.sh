#!/bin/zsh
# MacWin ortak kurulum ve sürüm kontrol yardımcıları

APP_DIR="${APP_DIR:-$HOME/Applications}"
mkdir -p "$APP_DIR"

# "v1.2.3" -> "1.2.3"
normalize_ver() {
    echo "${1#v}" | sed -E 's/[^0-9.].*$//'
}

# Kurulu .app sürümünü oku (yoksa boş döner)
installed_version() {
    local app_name="$1"
    local plist="$APP_DIR/$app_name/Contents/Info.plist"
    if [[ -f "$plist" ]]; then
        /usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "$plist" 2>/dev/null || echo "bilinmiyor"
    elif [[ -f "/Applications/$app_name/Contents/Info.plist" ]]; then
        /usr/libexec/PlistBuddy -c "Print :CFBundleShortVersionString" "/Applications/$app_name/Contents/Info.plist" 2>/dev/null || echo "bilinmiyor"
    else
        echo ""
    fi
}

# GitHub releases/latest tag_name çek
github_latest_tag() {
    local repo="$1"
    curl -fsSL "https://api.github.com/repos/${repo}/releases/latest" | python3 -c "import sys,json; print(json.load(sys.stdin).get('tag_name',''))"
}

# GitHub releases/latest içinden regex eşleşen asset URL'sini çek
github_latest_asset_url() {
    local repo="$1"
    local pattern="$2"
    curl -fsSL "https://api.github.com/repos/${repo}/releases/latest" | python3 -c "
import sys, json, re
d = json.load(sys.stdin)
pat = re.compile(sys.argv[1])
for a in d.get('assets', []):
    if pat.search(a['name']):
        print(a['browser_download_url'])
        break
" "$pattern"
}

# Kullanıcıya güncelleme / kurulum sorusu sor. 0 = kur/güncelle, 1 = atla
confirm_install_or_update() {
    local title="$1"
    local app_name="$2"
    local latest_raw="$3"

    local current_raw
    current_raw="$(installed_version "$app_name")"
    local latest_norm
    latest_norm="$(normalize_ver "$latest_raw")"
    local current_norm
    current_norm="$(normalize_ver "$current_raw")"

    echo ""
    echo "------------------------------------------------------------"
    echo "Uygulama : $title"
    if [[ -z "$current_raw" ]]; then
        echo "Durum    : Kurulu değil (En son sürüm: $latest_raw)"
        printf "Kurulsun mu? [E/h]: "
        read -r ans
        [[ -z "$ans" || "$ans" =~ ^[EeYy]$ ]] && return 0 || return 1
    elif [[ "$current_norm" == "$latest_norm" ]]; then
        echo "Durum    : Zaten güncel (v$current_norm)"
        printf "Yine de yeniden kurulsun mu? [e/H]: "
        read -r ans
        [[ "$ans" =~ ^[EeYy]$ ]] && return 0 || return 1
    else
        echo "Durum    : GÜNCELLEME VAR! Kurulu: v$current_norm  -->  Yeni: $latest_raw"
        printf "Güncellensin mi? [E/h]: "
        read -r ans
        [[ -z "$ans" || "$ans" =~ ^[EeYy]$ ]] && return 0 || return 1
    fi
}

# ZIP içinden .app kur + karantina temizle + imza doğrula
install_app_from_zip() {
    local url="$1"
    local app_name="$2"
    local expected_sha="${3:-}"
    local tmp
    tmp="$(mktemp -d /tmp/macwin-zip.XXXXXX)"

    curl -fsSL -o "$tmp/pkg.zip" "$url"
    if [[ -n "$expected_sha" ]]; then
        local actual_sha
        actual_sha="$(shasum -a 256 "$tmp/pkg.zip" | awk '{print $1}')"
        if [[ "$expected_sha" != "$actual_sha" ]]; then
            echo "HATA: SHA-256 doğrulaması başarısız ($app_name)!" >&2
            rm -rf "$tmp"
            return 1
        fi
        echo "  ✓ SHA-256 doğrulandı."
    fi

    ditto -xk "$tmp/pkg.zip" "$tmp/out"
    local found_app
    found_app="$(find "$tmp/out" -maxdepth 2 -name "$app_name" -type d | head -n 1)"
    if [[ -z "$found_app" ]]; then
        echo "HATA: $app_name arşiv içinde bulunamadı!" >&2
        rm -rf "$tmp"
        return 1
    fi

    rm -rf "$APP_DIR/$app_name"
    cp -R "$found_app" "$APP_DIR/$app_name"
    xattr -dr com.apple.quarantine "$APP_DIR/$app_name" 2>/dev/null || true
    codesign --verify --deep --strict "$APP_DIR/$app_name" && echo "  ✓ İmza doğrulandı."
    rm -rf "$tmp"
    echo "  ✓ Kuruldu: $APP_DIR/$app_name"
}

# DMG içinden .app kur + karantina temizle + imza doğrula
install_app_from_dmg() {
    local url="$1"
    local app_name="$2"
    local tmp
    tmp="$(mktemp -d /tmp/macwin-dmg.XXXXXX)"

    curl -fsSL -o "$tmp/pkg.dmg" "$url"
    mkdir -p "$tmp/mnt"
    hdiutil attach "$tmp/pkg.dmg" -nobrowse -quiet -mountpoint "$tmp/mnt"

    local found_app
    found_app="$(find "$tmp/mnt" -maxdepth 2 -name "$app_name" -type d | head -n 1)"
    if [[ -z "$found_app" ]]; then
        hdiutil detach "$tmp/mnt" -quiet || true
        rm -rf "$tmp"
        echo "HATA: $app_name DMG içinde bulunamadı!" >&2
        return 1
    fi

    rm -rf "$APP_DIR/$app_name"
    cp -R "$found_app" "$APP_DIR/$app_name"
    hdiutil detach "$tmp/mnt" -quiet || true
    xattr -dr com.apple.quarantine "$APP_DIR/$app_name" 2>/dev/null || true
    codesign --verify --deep --strict "$APP_DIR/$app_name" && echo "  ✓ İmza doğrulandı."
    rm -rf "$tmp"
    echo "  ✓ Kuruldu: $APP_DIR/$app_name"
}

# Türkçe Localizable.strings yamasını .app paketine uygula + yeniden imzala
apply_tr_patch() {
    local app_name="$1"
    local strings_file="$2"
    local app_path="$APP_DIR/$app_name"

    [[ -d "$app_path" && -f "$strings_file" ]] || return 0
    mkdir -p "$app_path/Contents/Resources/tr.lproj"
    cp "$strings_file" "$app_path/Contents/Resources/tr.lproj/Localizable.strings"

    local plist="$app_path/Contents/Info.plist"
    if ! /usr/libexec/PlistBuddy -c "Print :CFBundleLocalizations" "$plist" >/dev/null 2>&1; then
        /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations array" "$plist"
        /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations:0 string en" "$plist"
        /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations:1 string tr" "$plist"
    elif ! /usr/libexec/PlistBuddy -c "Print :CFBundleLocalizations" "$plist" | grep -q "tr"; then
        /usr/libexec/PlistBuddy -c "Add :CFBundleLocalizations: string tr" "$plist"
    fi

    local sign_id="${MACWIN_SIGN_IDENTITY:-MacWin Local Dev}"
    if security find-identity -v -p codesigning 2>/dev/null | grep -Fq "\"$sign_id\""; then
        codesign --force --deep --sign "$sign_id" "$app_path" >/dev/null
    else
        codesign --force --deep --sign - "$app_path" >/dev/null
    fi
    xattr -dr com.apple.quarantine "$app_path" 2>/dev/null || true
    codesign --verify --deep --strict "$app_path" && echo "  ✓ Türkçe yama uygulandı ve imzalandı ($app_name)."
}
