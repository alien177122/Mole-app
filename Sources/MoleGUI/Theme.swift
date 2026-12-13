import SwiftUI
import AppKit

enum MoleTheme {
    static let background = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 0.07, green: 0.07, blue: 0.08, alpha: 1)
            : NSColor(red: 0.96, green: 0.96, blue: 0.97, alpha: 1)
    })
    static let panel = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 0.11, green: 0.11, blue: 0.12, alpha: 1)
            : NSColor(red: 1.0, green: 1.0, blue: 1.0, alpha: 1)
    })
    static let border = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 0.22, green: 0.22, blue: 0.24, alpha: 1)
            : NSColor(red: 0.82, green: 0.82, blue: 0.84, alpha: 1)
    })
    static let accent = Color(red: 1.0, green: 0.55, blue: 0.1)
    static let accentSoft = Color(red: 1.0, green: 0.55, blue: 0.1).opacity(0.15)
    static let text = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 0.92, green: 0.92, blue: 0.94, alpha: 1)
            : NSColor(red: 0.12, green: 0.12, blue: 0.14, alpha: 1)
    })
    static let muted = Color(nsColor: NSColor(name: nil) { appearance in
        appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
            ? NSColor(red: 0.55, green: 0.55, blue: 0.58, alpha: 1)
            : NSColor(red: 0.45, green: 0.45, blue: 0.48, alpha: 1)
    })
    static let success = Color(red: 0.3, green: 0.85, blue: 0.5)
    static let danger = Color(red: 0.95, green: 0.35, blue: 0.35)

    static let mono = Font.system(.body, design: .monospaced)
    static let monoSmall = Font.system(.caption, design: .monospaced)
    static let monoTitle = Font.system(.title2, design: .monospaced).weight(.bold)
}