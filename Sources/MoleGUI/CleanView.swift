import SwiftUI

struct CleanView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true
    @State private var whitelist = false

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: L10n.string("clean.title"), subtitle: L10n.string("clean.subtitle")) {
                HStack(spacing: 12) {
                    Toggle(L10n.string("dryrun"), isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Toggle(L10n.string("whitelist"), isOn: $whitelist)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Spacer()
                    RunButton(isRunning: runner.isRunning) {
                        var args = ["clean"]
                        if whitelist { args.append("--whitelist") }
                        runner.run(args, dryRun: dryRun)
                    }
                    Button {
                        var args = ["clean"]
                        if whitelist { args.append("--whitelist") }
                        runner.run(args, dryRun: false)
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