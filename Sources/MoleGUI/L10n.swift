import Foundation

enum L10n {
    static let supportedLanguages = ["system", "en", "ru", "es", "fr", "de", "zh-Hans"]

    static var currentLanguage: String {
        let stored = UserDefaults.standard.string(forKey: "appLanguage") ?? "system"
        if stored == "system" {
            return Locale.current.language.languageCode?.identifier ?? "en"
        }
        return stored
    }

    static func string(_ key: String) -> String {
        let lang = currentLanguage
        if let path = Bundle.module.path(forResource: lang, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle.localizedString(forKey: key, value: key, table: nil)
        }
        // fallback to en
        if let path = Bundle.module.path(forResource: "en", ofType: "lproj"),
           let bundle = Bundle(path: path) {
            return bundle.localizedString(forKey: key, value: key, table: nil)
        }
        return key
    }
}