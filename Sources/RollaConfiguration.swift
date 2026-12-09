import Foundation
import UIKit

public struct RollaConfiguration {
    public let token: String
    public let refreshToken: String?
    public let tokenExpiresIn: TimeInterval?
    public let userId: String?
    public let partnerId: String
    public let environment: String
    public let disabledModules: Set<RollaDisabledModule>
    public let disabledDataSources: Set<RollaDataSource>
    /// SDK UI language. When set, it is authoritative for the Flutter engine's
    /// lifetime and replaces persisted picks and the user's backend profile
    /// language. nil keeps the profile-driven behavior.
    public let language: RollaLanguage?
    public let branding: RollaBranding?
    public let showOptionsButton: Bool
    public let showGoalsSection: Bool
    /// Custom URL scheme the Rolla backend redirects to at the end of a
    /// cloud-source OAuth flow (Garmin/Oura). Must match the `app_scheme`
    /// configured for your partner on the Rolla backend. When set, those
    /// connects run in an in-app auth session that returns to the app
    /// automatically. nil (default) opens them in the external browser.
    public let oauthCallbackScheme: String?
    /// Show the add button in the SDK's bottom bar, which opens the quick
    /// actions (start a workout, log a meal, ...). The SDK's tab menu is
    /// always hidden for native hosts, so false leaves no bottom bar at all.
    public let showAddButton: Bool
    /// Show the SDK's own data-source screens: the Connections page, the
    /// data-source picker and gate, and the historical import offer. Set false
    /// when your app connects sources and offers the import itself through
    /// ``Rolla/connectDataSource(_:setAsPrimary:completion:)`` and
    /// ``Rolla/startHistoricalImport(_:completion:)``. Rolla band pairing is
    /// not affected.
    public let showDataSourceScreens: Bool

    public init(
        token: String,
        refreshToken: String? = nil,
        tokenExpiresIn: TimeInterval? = nil,
        userId: String? = nil,
        partnerId: String,
        environment: String = "rnd",
        disabledModules: Set<RollaDisabledModule> = [],
        disabledDataSources: Set<RollaDataSource> = [],
        language: RollaLanguage? = nil,
        branding: RollaBranding? = nil,
        showOptionsButton: Bool = true,
        showGoalsSection: Bool = false,
        oauthCallbackScheme: String? = nil,
        showAddButton: Bool = true,
        showDataSourceScreens: Bool = true
    ) {
        self.token = token
        self.refreshToken = refreshToken
        self.tokenExpiresIn = tokenExpiresIn
        self.userId = userId
        self.partnerId = partnerId
        self.environment = environment
        self.disabledModules = disabledModules
        self.disabledDataSources = disabledDataSources
        self.language = language
        self.branding = branding
        self.showOptionsButton = showOptionsButton
        self.showGoalsSection = showGoalsSection
        self.oauthCallbackScheme = oauthCallbackScheme
        self.showAddButton = showAddButton
        self.showDataSourceScreens = showDataSourceScreens
    }
}

/// Visual identity of the SDK UI. Every field is optional: a set field
/// overrides the SDK's built-in default individually — unset fields keep it.
public struct RollaBranding {
    /// Display name of the host app, shown wherever SDK copy refers to the app
    /// (consent, permission and access-code texts). nil keeps the generic wording.
    public let hostAppName: String?
    /// Seeds the SDK's entire color scheme (buttons, navigation, inputs,
    /// charts, share cards) in both light and dark themes.
    public let primaryColor: UIColor?
    /// Theme the SDK UI runs in: light, dark, or following the device (system).
    public let themeMode: RollaThemeMode?
    /// Path of a logo asset pre-bundled into the SDK by Rolla, shown in the
    /// top app bar and on activity share cards.
    public let headerLogoAsset: String?
    /// Privacy policy URL linked from the consent screen.
    public let privacyUrl: String?
    /// Whether the SDK UI uses generic "fitness device" wording (true) or
    /// Rolla Band-specific naming, imagery, and copy (false). Unset keeps
    /// the SDK default: generic wording.
    public let removeRollaBandReferences: Bool?

    public init(
        hostAppName: String? = nil,
        primaryColor: UIColor? = nil,
        themeMode: RollaThemeMode? = nil,
        headerLogoAsset: String? = nil,
        privacyUrl: String? = nil,
        removeRollaBandReferences: Bool? = nil
    ) {
        self.hostAppName = hostAppName
        self.primaryColor = primaryColor
        self.themeMode = themeMode
        self.headerLogoAsset = headerLogoAsset
        self.privacyUrl = privacyUrl
        self.removeRollaBandReferences = removeRollaBandReferences
    }

    func toDictionary() -> [String: Any] {
        var dict: [String: Any] = [:]

        if let hostAppName = hostAppName {
            dict["hostAppName"] = hostAppName
        }
        if let primaryColor = primaryColor {
            dict["primaryColor"] = primaryColor.toInt()
        }
        if let themeMode = themeMode {
            dict["themeMode"] = themeMode.rawValue
        }
        if let logo = headerLogoAsset {
            dict["headerLogoAsset"] = logo
        }
        if let privacy = privacyUrl {
            dict["privacyUrl"] = privacy
        }
        if let removeRollaBandReferences = removeRollaBandReferences {
            dict["removeRollaBandReferences"] = removeRollaBandReferences
        }

        return dict
    }
}

/// Theme the SDK UI runs in: light, dark, or following the device (system).
public enum RollaThemeMode: String {
    case system
    case light
    case dark
}

private extension UIColor {
    func toInt() -> Int {
        var red: CGFloat = 0
        var green: CGFloat = 0
        var blue: CGFloat = 0
        var alpha: CGFloat = 0

        getRed(&red, green: &green, blue: &blue, alpha: &alpha)

        let a = Int(alpha * 255) << 24
        let r = Int(red * 255) << 16
        let g = Int(green * 255) << 8
        let b = Int(blue * 255)

        return a | r | g | b
    }
}
