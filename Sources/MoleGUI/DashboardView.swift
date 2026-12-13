import SwiftUI

struct DashboardView: View {
    @Binding var selection: ContentView.Section
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(L10n.string("dashboard.title"))
                .font(MoleTheme.monoTitle)
                .foregroundColor(MoleTheme.accent)
            Text(L10n.string("dashboard.subtitle"))
                .font(MoleTheme.mono)
                .foregroundColor(MoleTheme.muted)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 180)), GridItem(.adaptive(minimum: 180))], spacing: 16) {
                DashTile(title: L10n.string("tile.clean"), desc: L10n.string("tile.clean.desc"), icon: "trash", color: MoleTheme.accent) { selection = .clean }
                DashTile(title: L10n.string("tile.uninstall"), desc: L10n.string("tile.uninstall.desc"), icon: "xmark.bin", color: MoleTheme.danger) { selection = .uninstall }
                DashTile(title: L10n.string("tile.optimize"), desc: L10n.string("tile.optimize.desc"), icon: "bolt", color: MoleTheme.success) { selection = .optimize }
                DashTile(title: L10n.string("tile.analyze"), desc: L10n.string("tile.analyze.desc"), icon: "chart.bar", color: MoleTheme.accent) { selection = .analyze }
                DashTile(title: L10n.string("tile.status"), desc: L10n.string("tile.status.desc"), icon: "heart", color: MoleTheme.success) { selection = .status }
                DashTile(title: L10n.string("tile.purge"), desc: L10n.string("tile.purge.desc"), icon: "folder.badge.minus", color: MoleTheme.muted) { selection = .purge }
            }

            VStack(alignment: .leading, spacing: 10) {
                Text(L10n.string("settings"))
                    .font(MoleTheme.mono.weight(.semibold))
                    .foregroundColor(MoleTheme.accent)
                Toggle(L10n.string("launch_at_login"), isOn: Binding(
                    get: { LaunchAtLogin.isEnabled },
                    set: { newValue in
                        do { try LaunchAtLogin.setEnabled(newValue) } catch { }
                    }
                ))
                .toggleStyle(.switch)
                .foregroundColor(MoleTheme.text)

                Toggle(L10n.string("notifications"), isOn: Binding(
                    get: { MoleNotifications.isEnabled },
                    set: { MoleNotifications.setEnabled($0) }
                ))
                .toggleStyle(.switch)
                .foregroundColor(MoleTheme.text)
            }
            .padding(16)
            .background(MoleTheme.panel)
            .cornerRadius(10)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(MoleTheme.border, lineWidth: 1))

            Spacer()
        }
        .padding(24)
    }
}

struct DashTile: View {
    let title: String
    let desc: String
    let icon: String
    let color: Color
    let action: () -> Void
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            VStack(alignment: .leading, spacing: 8) {
                Image(systemName: icon)
                    .font(.title2)
                    .foregroundColor(color)
                    .scaleEffect(hovered ? 1.15 : 1.0)
                Text(title)
                    .font(MoleTheme.mono.weight(.semibold))
                    .foregroundColor(MoleTheme.text)
                Text(desc)
                    .font(MoleTheme.monoSmall)
                    .foregroundColor(MoleTheme.muted)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(MoleTheme.panel)
            .cornerRadius(10)
            .overlay(RoundedRectangle(cornerRadius: 10).stroke(hovered ? MoleTheme.accent : MoleTheme.border, lineWidth: hovered ? 1.5 : 1))
            .scaleEffect(hovered ? 1.03 : 1.0)
            .shadow(color: hovered ? MoleTheme.accent.opacity(0.25) : .clear, radius: 8, x: 0, y: 4)
        }
        .buttonStyle(.plain)
        .onHover { hovered = $0 }
        .animation(.spring(response: 0.3, dampingFraction: 0.7), value: hovered)
    }
}