import SwiftUI

struct AnalyzeView: View {
    @StateObject private var runner = CommandRunner()
    @State private var path = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: "Analyze", subtitle: "Explore disk usage") {
                HStack(spacing: 12) {
                    TextField("Path (optional, e.g. /Volumes)", text: $path)
                        .textFieldStyle(.plain)
                        .font(MoleTheme.mono)
                        .foregroundColor(MoleTheme.text)
                        .padding(8)
                        .background(MoleTheme.panel)
                        .cornerRadius(6)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(MoleTheme.border, lineWidth: 1))
                    Button {
                        var args = ["analyze"]
                        if !path.isEmpty { args.append(path) }
                        runner.run(args)
                    } label: {
                        Text(runner.isRunning ? "Running..." : "Run")
                            .font(MoleTheme.mono.weight(.semibold))
                            .foregroundColor(.black)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(MoleTheme.accent)
                            .cornerRadius(6)
                    }
                    .buttonStyle(.plain)
                    .disabled(runner.isRunning)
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