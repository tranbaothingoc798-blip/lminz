import SwiftUI

enum DS {
    enum Colors {
        static let background = Color(hex: "0D0F14")
        static let surface = Color(hex: "161821")
        static let surfaceElevated = Color(hex: "1E2029")
        static let accent = Color(hex: "E8614D")
        static let accentMuted = Color(hex: "E8614D").opacity(0.15)
        static let accentPressed = Color(hex: "C44A3A")
        static let gold = Color(hex: "C9A96E")
        static let goldMuted = Color(hex: "C9A96E").opacity(0.15)
        static let textPrimary = Color(hex: "F5F2ED")
        static let textSecondary = Color(hex: "8A8A8E")
        static let textTertiary = Color(hex: "4A4A4E")
        static let success = Color(hex: "4CAF82")
        static let warning = Color(hex: "E8A84D")
        static let danger = Color(hex: "E8614D")
        static let border = Color(hex: "252730")
        static let progressTrack = Color(hex: "252730")
        static let scanRing = Color(hex: "E8614D").opacity(0.3)
        static let scanRingActive = Color(hex: "E8614D").opacity(0.8)
        static let scanLabel = Color(hex: "F5F2ED").opacity(0.6)
    }

    enum Typography {
        static func displayLarge() -> Font { .system(size: 32, weight: .thin) }
        static func displayMedium() -> Font { .system(size: 22, weight: .thin) }
        static func displaySmall() -> Font { .system(size: 13, weight: .light) }
        static func editorialLarge() -> Font { .system(size: 28, weight: .bold, design: .serif) }
        static func editorialMedium() -> Font { .system(size: 22, weight: .bold, design: .serif) }
        static func heading() -> Font { .system(size: 20, weight: .semibold) }
        static func body1() -> Font { .system(size: 16) }
        static func body2() -> Font { .system(size: 14) }
        static func caption() -> Font { .system(size: 12) }
        static func label() -> Font { .system(size: 11, weight: .medium) }
        static func dataHero() -> Font { .system(size: 72, weight: .thin) }
        static func dataLarge() -> Font { .system(size: 48, weight: .light) }
        static func dataMedium() -> Font { .system(size: 28, weight: .medium) }
        static func button() -> Font { .system(size: 16, weight: .semibold) }
    }

    enum Spacing {
        static let xs: CGFloat = 4
        static let sm: CGFloat = 8
        static let md: CGFloat = 16
        static let lg: CGFloat = 24
        static let xl: CGFloat = 32
        static let xxl: CGFloat = 48
        static let section: CGFloat = 56
    }

    enum Radius {
        static let sm: CGFloat = 8
        static let md: CGFloat = 12
        static let lg: CGFloat = 16
        static let button: CGFloat = 12
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        self.init(.sRGB,
                  red: Double((int >> 16) & 0xFF) / 255,
                  green: Double((int >> 8) & 0xFF) / 255,
                  blue: Double(int & 0xFF) / 255,
                  opacity: 1)
    }
}
