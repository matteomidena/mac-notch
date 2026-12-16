import Foundation

/// Whether OpenNotch shows its icon in the menu bar. With it hidden, Settings (which also holds Quit)
/// stays reachable from the gear button next to the open notch's tabs.
enum MenuBarPreference {
    static let key = "cafe.notch.showMenuBarIcon"

    /// Call once at launch, before anything reads the key: the icon is shown unless the user turned it off.
    static func registerDefault() {
        UserDefaults.standard.register(defaults: [key: true])
    }

    static var showsIcon: Bool { UserDefaults.standard.bool(forKey: key) }
}

extension Notification.Name {
    /// Posted by the Settings toggle after it writes the preference; the app delegate shows or hides the icon.
    static let menuBarPreferenceChanged = Notification.Name("cafe.notch.menuBarPreferenceChanged")

    /// Posted by the notch's settings button; the app delegate opens the Settings window.
    static let openNotchSettings = Notification.Name("cafe.notch.openSettings")
}
