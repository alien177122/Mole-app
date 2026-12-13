import SwiftUI

struct StatusView: View {
    @StateObject private var runner = CommandRunner()
    @State private var model: StatusModel? = nil

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: "Status", subtitle: "Monitor system health") {
                HStack(spacing: 12) {
                    Button {
                        runner.run(["status"])
                    } label: {
                        Text(runner.isRunning ? "Running..." : "Refresh")
                            .font(MoleTheme.mono.weight(.semibold))
                            .foregroundColor(.black)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(MoleTheme.accent)
                            .cornerRadius(6)
                    }
                    .buttonStyle(.plain)
                    .disabled(runner.isRunning)
                    Spacer()
                }

                if let m = model {
                    LazyVGrid(columns: [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())], spacing: 12) {
                        MetricTile(title: "Host", value: m.host ?? "—", icon: "desktopcomputer")
                        MetricTile(title: "Health", value: "\(m.health_score ?? 0)", icon: "heart.fill", accent: scoreColor(m.health_score))
                        MetricTile(title: "Uptime", value: m.uptime ?? "—", icon: "clock")
                        MetricTile(title: "CPU", value: String(format: "%.1f%%", m.cpu?.usage ?? 0), icon: "cpu")
                        MetricTile(title: "Memory", value: String(format: "%.1f%%", m.memory?.used_percent ?? 0), icon: "memorychip")
                        MetricTile(title: "Disk", value: m.hardware?.disk_size ?? "—", icon: "internaldrive")
                    }
                    if let msg = m.health_score_msg {
                        Text(msg)
                            .font(MoleTheme.monoSmall)
                            .foregroundColor(MoleTheme.muted)
                            .padding(.top, 4)
                    }
                }

                TerminalOutputView(text: runner.output)
                    .frame(height: 220)
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(MoleTheme.border, lineWidth: 1))
            }
        }
        .padding(24)
        .onChange(of: runner.output) { _, _ in
            parse()
        }
        .onAppear {
            if runner.output.isEmpty { runner.run(["status"]) }
        }
    }

    private func parse() {
        let trimmed = runner.output.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let data = trimmed.data(using: .utf8) else { return }
        if let decoded = try? JSONDecoder().decode(StatusModel.self, from: data) {
            model = decoded
        }
    }

    private func scoreColor(_ score: Int?) -> Color {
        guard let s = score else { return MoleTheme.muted }
        if s >= 80 { return MoleTheme.success }
        if s >= 50 { return MoleTheme.accent }
        return MoleTheme.danger
    }
}

struct MetricTile: View {
    let title: String
    let value: String
    let icon: String
    var accent: Color = MoleTheme.accent
    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            HStack {
                Image(systemName: icon).foregroundColor(accent)
                Text(title).font(MoleTheme.monoSmall).foregroundColor(MoleTheme.muted)
            }
            Text(value)
                .font(MoleTheme.mono.weight(.semibold))
                .foregroundColor(MoleTheme.text)
                .lineLimit(1)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(12)
        .background(MoleTheme.panel)
        .cornerRadius(8)
        .overlay(RoundedRectangle(cornerRadius: 8).stroke(MoleTheme.border, lineWidth: 1))
    }
}