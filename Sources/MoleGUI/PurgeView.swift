import SwiftUI

struct PurgeView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: L10n.string("purge.title"), subtitle: L10n.string("purge.subtitle")) {
                HStack(spacing: 12) {
                    Toggle(L10n.string("dryrun"), isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Spacer()
                    RunButton(isRunning: runner.isRunning) {
                        runner.run(["purge"], dryRun: dryRun)
                    }
                    Button {
                        runner.run(["purge"], dryRun: false)
                    } label: {
                        Text(L10n.string("execute"))
                            .font(MoleTheme.mono.weight(.semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 18)
                            .padding(.vertical, 8)
                            .background(MoleTheme.danger)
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