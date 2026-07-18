import SwiftUI

/// Two palettes are maintained side by side so the team can compare a dark glass/neon
/// look against a light, warm, illustrated look before committing to one. Toggle via
/// `ThemeManager` (see below) — every `Theme.xxx` reference re-resolves against
/// whichever mode is currently active.
enum ThemeMode: String, CaseIterable, Identifiable {
    case dark, light
    var id: String { rawValue }

    var label: String {
        switch self {
        case .dark: return "Dark"
        case .light: return "Light"
        }
    }
}

@MainActor
final class ThemeManager: ObservableObject {
    private static let storageKey = "yavigator.themeMode"

    @Published var mode: ThemeMode {
        didSet {
            UserDefaults.standard.set(mode.rawValue, forKey: Self.storageKey)
            Theme.mode = mode
        }
    }

    init() {
        let stored = UserDefaults.standard.string(forKey: Self.storageKey)
        let initial = stored.flatMap(ThemeMode.init(rawValue:)) ?? .dark
        mode = initial
        Theme.mode = initial
    }
}

enum Theme {
    /// Backing store the whole namespace reads from. Set once at launch by `ThemeManager`,
    /// and again on every toggle — pair changes to this with an `.id(mode)` on the root
    /// view so SwiftUI rebuilds the tree instead of leaving stale colors in place.
    fileprivate(set) static var mode: ThemeMode = .dark

    // MARK: Surfaces

    static var background: Color {
        mode == .dark ? ink : cream
    }

    static var backgroundElevated: Color {
        mode == .dark
            ? Color(red: 0.06, green: 0.06, blue: 0.065)
            : Color(red: 0.99, green: 0.965, blue: 0.925)
    }

    static var surface: Color {
        mode == .dark
            ? Color(red: 0.09, green: 0.09, blue: 0.095)
            : Color.white
    }

    static var surfaceHighlight: Color {
        mode == .dark
            ? Color(red: 0.135, green: 0.135, blue: 0.14)
            : Color(red: 0.97, green: 0.94, blue: 0.9)
    }

    static var card: Color { surface }

    // Back to black — neutral, near-true black instead of a tinted ink.
    static let ink = Color(red: 0.035, green: 0.035, blue: 0.04)
    // Warm cream, matching the illustrated-style reference (not tinted white).
    static let cream = Color(red: 0.984, green: 0.953, blue: 0.902)

    // MARK: Text

    static var textPrimary: Color {
        mode == .dark ? Color(red: 0.97, green: 0.97, blue: 0.96) : Color(red: 0.12, green: 0.1, blue: 0.09)
    }

    static var textSecondary: Color {
        mode == .dark ? Color(red: 0.62, green: 0.63, blue: 0.65) : Color(red: 0.46, green: 0.42, blue: 0.38)
    }

    static var textTertiary: Color {
        mode == .dark ? Color(red: 0.42, green: 0.43, blue: 0.45) : Color(red: 0.64, green: 0.6, blue: 0.55)
    }

    static var stone: Color { textSecondary }

    // MARK: Brand accents — constant across modes

    // Turquoise + yellow, straight from the Yavigator pitch deck's brand palette.
    static let accentTurquoise = Color(red: 0.251, green: 0.878, blue: 0.816)
    static let accentYellow = Color(red: 0.953, green: 0.780, blue: 0.200)

    /// Solid representative tone for single-color contexts (icon tints, text, glow, borders).
    static let accent = accentTurquoise
    static var accentDim: Color { accent.opacity(mode == .dark ? 0.16 : 0.14) }
    static let sunrise = accentYellow

    static let accentGradient = LinearGradient(
        colors: [accentTurquoise, accentYellow],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )

    // MARK: Hairlines

    static var hairline: Color {
        mode == .dark ? Color.white.opacity(0.10) : Color.black.opacity(0.07)
    }

    static var hairlineStrong: Color {
        mode == .dark ? Color.white.opacity(0.16) : Color.black.opacity(0.12)
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let xl: CGFloat = 24
        static let xxl: CGFloat = 32
    }

    enum Radius {
        static let card: CGFloat = 32
        static let tile: CGFloat = 20
        static let chip: CGFloat = 16
        static let sheet: CGFloat = 36
    }

    enum CardShadow {
        static var color: Color {
            Theme.mode == .dark ? Color.black.opacity(0.4) : Color(red: 0.4, green: 0.32, blue: 0.2).opacity(0.16)
        }
        static let radius: CGFloat = 24
        static let y: CGFloat = 14
    }

    enum Glow {
        static func radial(_ color: Color = accent, opacity: Double = 0.35) -> RadialGradient {
            let scaled = Theme.mode == .dark ? opacity : opacity * 0.6
            return RadialGradient(
                colors: [color.opacity(scaled), color.opacity(0)],
                center: .center,
                startRadius: 0,
                endRadius: 220
            )
        }
    }
}

// MARK: - Glass surfaces

extension View {
    /// A frosted, translucent panel with a soft hairline edge — the base building block
    /// for the glassy look used across cards, chips, and the tab bar. Adapts its material
    /// colorScheme so it still reads as "frosted" (not muddy) in light mode.
    func glassSurface(_ radius: CGFloat = Theme.Radius.card, tint: Color = .white, tintOpacity: Double = 0.04) -> some View {
        let isDark = Theme.mode == .dark
        return background {
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .fill(.ultraThinMaterial)
                .environment(\.colorScheme, isDark ? .dark : .light)
                .overlay {
                    RoundedRectangle(cornerRadius: radius, style: .continuous)
                        .fill((isDark ? tint : Theme.ink).opacity(isDark ? tintOpacity : tintOpacity * 0.5))
                }
        }
        .overlay {
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .strokeBorder(
                    LinearGradient(
                        colors: [Theme.hairlineStrong, Theme.hairline.opacity(0.3)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ),
                    lineWidth: 1
                )
        }
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }

    func themeCardBorder(_ radius: CGFloat = Theme.Radius.card) -> some View {
        overlay {
            RoundedRectangle(cornerRadius: radius, style: .continuous)
                .strokeBorder(Theme.hairline)
        }
    }

    func themeShadow() -> some View {
        shadow(color: Theme.CardShadow.color, radius: Theme.CardShadow.radius, x: 0, y: Theme.CardShadow.y)
    }
}

// MARK: - Typography

/// Space Grotesk — a geometric, distinctive grotesk (SIL OFL) swapped in for the
/// previous system-rounded type, bundled as four static weights. Only four weights
/// ship (Light/Regular/Medium/Bold), so every `Font.Weight` collapses onto one of
/// those four rather than silently rendering as Bold — keep this switch exhaustive
/// if new weights get used at call sites.
extension Font {
    private static func spaceGrotesk(_ size: CGFloat, weight: Font.Weight) -> Font {
        let name: String
        switch weight {
        case .light, .thin, .ultraLight:
            name = "SpaceGrotesk-Light"
        case .regular:
            name = "SpaceGrotesk-Regular"
        case .medium, .semibold:
            name = "SpaceGrotesk-Medium"
        default:
            name = "SpaceGrotesk-Bold"
        }
        return .custom(name, size: size)
    }

    static func heading(_ size: CGFloat, weight: Font.Weight = .bold) -> Font {
        spaceGrotesk(size, weight: weight)
    }

    static func body(_ size: CGFloat, weight: Font.Weight = .regular) -> Font {
        spaceGrotesk(size, weight: weight)
    }
}

extension OpportunityCategory {
    var tint: Color {
        switch self {
        case .volunteering: return .init(red: 0.55, green: 0.85, blue: 0.55)
        case .exchange: return .init(red: 0.58, green: 0.64, blue: 1.0)
        case .travelPass: return .init(red: 0.35, green: 0.82, blue: 0.85)
        case .training: return .init(red: 0.78, green: 0.62, blue: 1.0)
        case .culture: return .init(red: 1.0, green: 0.58, blue: 0.6)
        case .other: return Theme.textSecondary
        }
    }

    var gradient: LinearGradient {
        LinearGradient(colors: [tint, tint.opacity(0.7)], startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}

extension OpportunityTheme {
    /// Distinct hue per subject tag, so two cards in the same broad category (both
    /// "Youth Exchange") but different subjects (climate vs. media) read as visually
    /// different — subject first, category second.
    private static let tints: [String: Color] = [
        "climate": .init(red: 0.42, green: 0.75, blue: 0.42),
        "environment": .init(red: 0.42, green: 0.75, blue: 0.42),
        "digital-skills": .init(red: 0.45, green: 0.62, blue: 0.95),
        "ai": .init(red: 0.45, green: 0.62, blue: 0.95),
        "cooking": .init(red: 0.95, green: 0.6, blue: 0.35),
        "culinary": .init(red: 0.95, green: 0.6, blue: 0.35),
        "animals": .init(red: 0.85, green: 0.68, blue: 0.4),
        "media": .init(red: 0.65, green: 0.55, blue: 0.95),
        "inclusion": .init(red: 0.95, green: 0.55, blue: 0.7),
        "energy": .init(red: 0.95, green: 0.78, blue: 0.25),
        "health": .init(red: 0.95, green: 0.5, blue: 0.55),
        "social": .init(red: 0.55, green: 0.7, blue: 0.9),
        "sports": .init(red: 0.9, green: 0.45, blue: 0.4),
        "arts": .init(red: 0.85, green: 0.5, blue: 0.85),
        "music": .init(red: 0.6, green: 0.5, blue: 0.9),
        "language": .init(red: 0.35, green: 0.75, blue: 0.75),
        "tech": .init(red: 0.4, green: 0.68, blue: 0.9),
    ]

    var tint: Color {
        Self.tints[tag] ?? category.tint
    }

    var gradient: LinearGradient {
        LinearGradient(colors: [tint, tint.opacity(0.68)], startPoint: .topLeading, endPoint: .bottomTrailing)
    }
}
