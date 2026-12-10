# MacWin (`macwindows`)

macOS üzerinde sistemi kasmadan (tamamen yerel Swift/AppKit araçlarla) Windows 10/11 görev çubuğu, dosya gezgini, `Alt+Tab`, pencere bölme, pano geçmişi ve fare/kes-yapıştır alışkanlıklarını kuran **Türkçe, modüler ve güncelleme kontrollü** paket.

## Klasör Yapısı

Her araç kendi klasöründedir; isterseniz tek tek, isterseniz ana kurucuyla hepsini seçerek kurabilirsiniz:

| Klasör | Araç | Görevi | Türkçe |
| :--- | :--- | :--- | :--- |
| `wtaskbar-tr/` | **WTaskbar (TR)** | Windows 10/Vista/XP görev çubuğu + Başlat menüsü | Yerleşik (`tr.lproj`, bu depoda eklendi) |
| `strata-files/` | **Strata Files** | Hızlı yerel dosya gezgini (Finder alternatifi) | Yerleşik (`tr.lproj`) |
| `rectangle/` | **Rectangle** | Windows ekran bölme / Snap | Yerleşik (`tr.lproj`) |
| `alttab/` | **AltTab** | Birebir Windows `Alt+Tab` pencere önizleme | Yerleşik |
| `maccy/` | **Maccy** | Windows `Win+V` pano geçmişi | Yerleşik |
| `command-x/` | **Command X** | Finder'da gerçek `Cmd+X` dosya kes-yapıştır | Menü aracı |
| `linearmouse/` | **LinearMouse** | Harici farede Windows kaydırma ve ivmesiz imleç | Yerleşik (`tr.lproj`) |
| `keepingyouawake/` | **KeepingYouAwake** | Amphetamine yerine tek tıkla uykuyu engelleme + süre seçimi | Yerleşik (`tr.lproj`) |
| `windows-ayarlari/` | **Windows Ayarları** | WTaskbar Win10 düzeni + Finder + başlık çubuğu Doldur | Betik |
| `i18n-tr/` | **Ortak Türkçe i18n** | Yeni açık kaynak araçları Türkçeleştirmek için sözlük + tarayıcı | `sozluk-tr.json` + `cevir-kontrol.py` |

## Karantinasız Terminal Kurulumu (Güncelleme Kontrollü)

`install-macos.sh` her araç için kurulu sürüm ile en son sürümü karşılaştırır; güncelleme varsa uyarır, kurulum/güncelleme kararını size bırakır. İndirmelerde SHA-256 ve kod imzası doğrular, `com.apple.quarantine` etiketini otomatik temizler:

```zsh
git clone https://github.com/SDcode19/MacWin.git macwindows
cd macwindows
./install-macos.sh
```

Tek bir aracı kurmak/güncellemek için ilgili klasördeki betiği çalıştırabilirsiniz:

```zsh
./alttab/install.sh
./maccy/install.sh
```

> Kurulum sonrası *Sistem Ayarları → Gizlilik ve Güvenlik → Erişilebilirlik* bölümünden kurduğunuz araçlara (`WTaskbar`, `Rectangle`, `AltTab`, `LinearMouse`) izin verin.

## Tarayıcıdan İndirilen `.dmg` / `.app` için Gatekeeper Açma

Tarayıcıdan elle indirilen paketlerde macOS Gatekeeper uyarısı alırsanız tek satırlık komutla karantinayı kaldırabilirsiniz:

```zsh
xattr -dr com.apple.quarantine /Applications/<Uygulama>.app
```

*(Kullanıcı klasörüne kurulduysa `/Applications/` yerine `~/Applications/` yazın.)*

## Yeniden Derlemede Tekrar İzin İstememesi İçin (1 Kez Yapılır)

`Strata Files`, `Rectangle`, `AltTab`, `Maccy`, `LinearMouse` ve `KeepingYouAwake` zaten geliştirici imzalıdır; güncellenince izin sıfırlanmaz.

Yerel derlenen **WTaskbar (TR)** için de izinlerin sıfırlanmaması adına **Anahtar Zinciri Erişimi (Keychain Access)** → *Sertifika Yardımcısı → Sertifika Oluştur…* yolundan:
- **Ad:** `MacWin Local Dev`
- **Kimlik Türü:** `Kendinden İmzalı Kök`
- **Sertifika Türü:** `Kod İmzalama`

oluşturmanız yeterlidir. `wtaskbar-tr/scripts/bundle.sh` bu sertifikayı otomatik algılar ve imzalar.

## Lisans ve Atıflar

- `wtaskbar-tr/`: [opewix/wtaskbar](https://github.com/opewix/wtaskbar) (MIT) üzerine 103 metinlik Türkçe (`tr.lproj/Localizable.strings`) desteği eklenmiştir.
- [cristipufu/strata-files](https://github.com/cristipufu/strata-files) (MIT)
- [rxhanson/Rectangle](https://github.com/rxhanson/Rectangle) (MIT)
- [lwouis/alt-tab-macos](https://github.com/lwouis/alt-tab-macos) (GPL-3.0)
- [p0deje/Maccy](https://github.com/p0deje/Maccy) (MIT)
- [linearmouse/linearmouse](https://github.com/linearmouse/linearmouse) (MIT)
- [newmarcel/KeepingYouAwake](https://github.com/newmarcel/KeepingYouAwake) (MIT)
- [Command X](https://sindresorhus.com/command-x) (Sindre Sorhus)
