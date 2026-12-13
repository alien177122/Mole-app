import SwiftUI

struct UninstallView: View {
    @StateObject private var runner = CommandRunner()
    @State private var dryRun = true
    @State private var appName = ""

    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            CommandCard(title: "Uninstall", subtitle: "Remove apps completely with leftovers") {
                HStack(spacing: 12) {
                    TextField("App name (optional)", text: $appName)
                        .textFieldStyle(.plain)
                        .font(MoleTheme.mono)
                        .foregroundColor(MoleTheme.text)
                        .padding(8)
                        .background(MoleTheme.panel)
                        .cornerRadius(6)
                        .overlay(RoundedRectangle(cornerRadius: 6).stroke(MoleTheme.border, lineWidth: 1))
                    Toggle("Dry run", isOn: $dryRun)
                        .toggleStyle(.switch)
                        .foregroundColor(MoleTheme.text)
                    Button {
                        var args = ["uninstall"]
                        if !appName.isEmpty { args.append(appName) }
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