import SwiftUI

struct AnalyzeView: View {
    @StateObject private var runner = CommandRunner()
    @State private var path = ""
    @State private var entries: [AnalyzeEntry] = []

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: L10n.string("analyze.title"), subtitle: L10n.string("analyze.subtitle")) {
                HStack(spacing: 12) {
                    TextField(L10n.string("path.placeholder"), text: $path)
                        .textFieldStyle(.plain)
                        .font(MoleTheme.mono)
                        .foregroundColor(MoleTheme.text)
                        .padding(8)
                        .background(MoleTheme.panel)
                        .cornerRadius(6)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(MoleTheme.border, lineWidth: 1))
                    RunButton(isRunning: runner.isRunning) {
                        entries = []
                        var args = ["analyze", "--json"]
                        if !path.isEmpty { args.append(path) }
                        runner.run(args)
                    }
                }

                if !entries.isEmpty {
                    ScrollView {
                        VStack(spacing: 6) {
                            ForEach(entries.sorted(by: { $0.size > $1.size })) { entry in
                                Button {
                                    path = entry.path
                                    entries = []
                                    let args = ["analyze", "--json", entry.path]
                                    runner.run(args)
                                } label: {
                                    HStack {
                                        Image(systemName: entry.is_dir ? "folder.fill" : "doc.fill")
                                            .foregroundColor(MoleTheme.accent)
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(entry.name)
                                                .font(MoleTheme.mono.weight(.semibold))
                                                .foregroundColor(MoleTheme.text)
                                                .lineLimit(1)
                                            Text(entry.path)
                                                .font(MoleTheme.monoSmall)
                                                .foregroundColor(MoleTheme.muted)
                                                .lineLimit(1)
                                        }
                                        Spacer()
                                        Text(formatBytes(entry.size))
                                            .font(MoleTheme.mono.weight(.semibold))
                                            .foregroundColor(MoleTheme.accent)
                                        if entry.is_dir {
                                            Image(systemName: "chevron.right")
                                                .font(.caption)
                                                .foregroundColor(MoleTheme.muted)
                                        }
                                    }
                                    .padding(10)
                                    .background(MoleTheme.panel)
                                    .cornerRadius(6)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                    }
                    .frame(height: 220)
                }

                TerminalOutputView(text: runner.output)
                    .frame(height: entries.isEmpty ? 360 : 140)
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(MoleTheme.border, lineWidth: 1))
            }
        }
        .padding(24)
        .onChange(of: runner.isRunning) { _, running in
            if !running { parse() }
        }
    }

    private func parse() {
        let trimmed = runner.output.trimmingCharacters(in: .whitespacesAndNewlines)
        guard let data = trimmed.data(using: .utf8) else { return }
        if let result = try? JSONDecoder().decode(AnalyzeResult.self, from: data) {
            entries = result.entries ?? []
        } else {
            // JSONL support
            var collected: [AnalyzeEntry] = []
            for line in trimmed.split(separator: "\n") {
                if let d = line.data(using: .utf8),
                   let r = try? JSONDecoder().decode(AnalyzeResult.self, from: d) {
                    collected.append(contentsOf: r.entries ?? [])
                }
            }
            if !collected.isEmpty { entries = collected }
        }
    }

    private func formatBytes(_ bytes: Int64) -> String {
        let formatter = ByteCountFormatter()
        formatter.countStyle = .file
        return formatter.string(fromByteCount: bytes)
    }
}