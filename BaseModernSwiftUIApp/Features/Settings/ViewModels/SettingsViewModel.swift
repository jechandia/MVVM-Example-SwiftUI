import Foundation
import Observation

@Observable
@MainActor
final class SettingsViewModel {
    private enum Keys {
        static let prefersDark = "settings.prefersDarkMode"
        static let username = "settings.username"
    }

    private let storage: KeyValueStorage

    var prefersDarkMode: Bool {
        didSet { storage.set(prefersDarkMode, forKey: Keys.prefersDark) }
    }

    var username: String {
        didSet { storage.set(username, forKey: Keys.username) }
    }

    let appVersion: String = Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"

    init(storage: KeyValueStorage) {
        self.storage = storage
        self.prefersDarkMode = storage.bool(forKey: Keys.prefersDark)
        self.username = storage.string(forKey: Keys.username) ?? ""
    }
}
