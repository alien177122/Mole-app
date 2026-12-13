import SwiftUI

enum MoleTheme {
    static let background = Color(.windowBackgroundColor)
    static let panel = Color(.controlBackgroundColor)
    static let border = Color(.separatorColor)
    static let accent = Color(red: 1.0, green: 0.55, blue: 0.1)
    static let accentSoft = Color(red: 1.0, green: 0.55, blue: 0.1).opacity(0.15)
    static let text = Color.primary
    static let muted = Color.secondary
    static let success = Color(red: 0.3, green: 0.85, blue: 0.5)
    static let danger = Color(red: 0.95, green: 0.35, blue: 0.35)

    static let mono = Font.system(.body, design: .monospaced)
    static let monoSmall = Font.system(.caption, design: .monospaced)
    static let monoTitle = Font.system(.title2, design: .monospaced).weight(.bold)
}