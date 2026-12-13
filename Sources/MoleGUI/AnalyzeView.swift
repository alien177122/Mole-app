import SwiftUI

struct AnalyzeView: View {
    @StateObject private var runner = CommandRunner()
    @State private var path = ""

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
                        var args = ["analyze"]
                        if !path.isEmpty { args.append(path) }
                        runner.run(args)
                    }
                }
                TerminalOutputView(text: runner.output)
                    .frame(height: 360)
                    .cornerRadius(8)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(MoleTheme.border, lineWidth: 1))
            }
        }
        .padding(24)
    }
}