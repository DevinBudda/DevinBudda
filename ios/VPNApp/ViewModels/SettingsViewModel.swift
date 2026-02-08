import SwiftUI

final class SettingsViewModel: ObservableObject {
    @AppStorage("themeOption") private var themeOptionRawValue = ThemeOption.system.rawValue

    @Published var selectedTheme: ThemeOption {
        didSet {
            themeOptionRawValue = selectedTheme.rawValue
        }
    }

    init() {
        selectedTheme = ThemeOption(rawValue: themeOptionRawValue) ?? .system
    }

    var colorScheme: ColorScheme? {
        switch selectedTheme {
        case .light:
            return .light
        case .dark:
            return .dark
        case .system:
            return nil
        }
    }
}

enum ThemeOption: String, CaseIterable, Identifiable {
    case system
    case light
    case dark

    var id: String { rawValue }

    var title: String {
        switch self {
        case .system:
            return "System"
        case .light:
            return "Light"
        case .dark:
            return "Dark"
        }
    }
}
