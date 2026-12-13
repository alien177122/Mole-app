import SwiftUI

struct UninstallView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true
    @State private var appName = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: L10n.string("uninstall.title"), subtitle: L10n.string("uninstall.subtitle")) {
                HStack(spacing: 12) {
                    TextField(L10n.string("appname.placeholder"), text: $appName)
                        .textFieldStyle(.plain)
                        .font(MoleTheme.mono)
                        .foregroundColor(MoleTheme.text)
                        .padding(8)
                        .background(MoleTheme.panel)
                        .cornerRadius(6)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(MoleTheme.border, lineWidth: 1))
                    Toggle(L10n.string("dryrun"), isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    RunButton(isRunning: runner.isRunning) {
                        var args = ["uninstall"]
                        if !appName.isEmpty { args.append(appName) }
                        runner.run(args, dryRun: dryRun)
                    }
                    Button {
                        var args = ["uninstall"]
                        if !appName.isEmpty { args.append(appName) }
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