import Foundation

/// Arayüz yerelleştirme katmanı: macOS standart Bundle/Localizable.strings (tr) + yerleşik ru/en desteği.
enum L {
    static let preferredLang: String = {
        let lang = Bundle.main.preferredLocalizations.first
            ?? Locale.preferredLanguages.first
            ?? "en"
        return String(lang.prefix(2)).lowercased()
    }()

    static let isRussian = preferredLang == "ru"
    static let isTurkish = preferredLang == "tr"

    static func t(_ ru: String, _ en: String) -> String {
        if isTurkish {
            return Bundle.main.localizedString(forKey: en, value: en, table: nil)
        }
        return isRussian ? ru : en
    }
}
