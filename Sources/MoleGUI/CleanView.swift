import SwiftUI

struct CleanView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true
    @State private var whitelist = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: "Clean", subtitle: "Free disk space — caches, logs, temp files") {
                HStack(spacing: 12) {
                    Toggle("Dry run", isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Toggle("Whitelist", isOn: $whitelist)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Spacer()
                    Button {
                        var args = ["clean"]
                        if whitelist { args.append("--whitelist") }
                        runner.run(args, dryRun: dryRun)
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

                    if runner.isRunning {
                        Button("Stop") { runner.cancel() }
                            .foregroundColor(MoleTheme.danger)
                            .font(MoleTheme.mono)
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