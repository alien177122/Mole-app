import SwiftUI

struct PurgeView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: "Purge", subtitle: "Remove old project artifacts") {
                HStack(spacing: 12) {
                    Toggle("Dry run", isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Spacer()
                    Button {
                        runner.run(["purge"], dryRun: dryRun)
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