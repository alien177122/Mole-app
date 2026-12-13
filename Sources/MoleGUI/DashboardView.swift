import SwiftUI

struct DashboardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text(L10n.string("dashboard.title"))
                .font(MoleTheme.monoTitle)
                .foregroundColor(MoleTheme.accent)
            Text(L10n.string("dashboard.subtitle"))
                .font(MoleTheme.mono)
                .foregroundColor(MoleTheme.muted)

            LazyVGrid(columns: [GridItem(.adaptive(minimum: 180)), GridItem(.adaptive(minimum: 180))], spacing: 16) {
                DashTile(title: L10n.string("tile.clean"), desc: L10n.string("tile.clean.desc"), icon: "trash", color: MoleTheme.accent)
                DashTile(title: L10n.string("tile.uninstall"), desc: L10n.string("tile.uninstall.desc"), icon: "xmark.bin", color: MoleTheme.danger)
                DashTile(title: L10n.string("tile.optimize"), desc: L10n.string("tile.optimize.desc"), icon: "bolt", color: MoleTheme.success)
                DashTile(title: L10n.string("tile.analyze"), desc: L10n.string("tile.analyze.desc"), icon: "chart.bar", color: MoleTheme.accent)
                DashTile(title: L10n.string("tile.status"), desc: L10n.string("tile.status.desc"), icon: "heart", color: MoleTheme.success)
                DashTile(title: L10n.string("tile.purge"), desc: L10n.string("tile.purge.desc"), icon: "folder.badge.minus", color: MoleTheme.muted)
            }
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
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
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
        .overlay(RoundedRectangle(cornerRadius: 10).stroke(MoleTheme.border, lineWidth: 1))
    }
}