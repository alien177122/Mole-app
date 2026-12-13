import SwiftUI

struct DashboardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 20) {
            Text("Dashboard")
                .font(MoleTheme.monoTitle)
                .foregroundColor(MoleTheme.accent)
            Text("Mole — deep clean and optimize your Mac.")
                .font(MoleTheme.mono)
                .foregroundColor(MoleTheme.muted)

            LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible())], spacing: 16) {
                DashTile(title: "Clean", desc: "Free disk space", icon: "trash", color: MoleTheme.accent)
                DashTile(title: "Uninstall", desc: "Remove apps fully", icon: "xmark.bin", color: MoleTheme.danger)
                DashTile(title: "Optimize", desc: "Refresh caches", icon: "bolt", color: MoleTheme.success)
                DashTile(title: "Analyze", desc: "Disk usage", icon: "chart.bar", color: MoleTheme.accent)
                DashTile(title: "Status", desc: "System health", icon: "heart", color: MoleTheme.success)
                DashTile(title: "Purge", desc: "Old artifacts", icon: "folder.badge.minus", color: MoleTheme.muted)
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