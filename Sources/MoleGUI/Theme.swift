import SwiftUI

enum MoleTheme {
    static let background = Color(red: 0.07, green: 0.07, blue: 0.08)
    static let panel = Color(red: 0.11, green: 0.11, blue: 0.12)
    static let border = Color(red: 0.22, green: 0.22, blue: 0.24)
    static let accent = Color(red: 1.0, green: 0.55, blue: 0.1)
    static let accentSoft = Color(red: 1.0, green: 0.55, blue: 0.1).opacity(0.15)
    static let text = Color(red: 0.92, green: 0.92, blue: 0.94)
    static let muted = Color(red: 0.55, green: 0.55, blue: 0.58)
    static let success = Color(red: 0.3, green: 0.85, blue: 0.5)
    static let danger = Color(red: 0.95, green: 0.35, blue: 0.35)

    static let mono = Font.system(.body, design: .monospaced)
    static let monoSmall = Font.system(.caption, design: .monospaced)
    static let monoTitle = Font.system(.title2, design: .monospaced).weight(.bold)
}