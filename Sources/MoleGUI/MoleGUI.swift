import SwiftUI

@main
struct MoleGUIApp: App {
    @StateObject private var statusRunner = CommandRunner()
    @State private var healthScore: Int = 0
    @AppStorage("themeMode") private var themeMode: String = "system"

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .windowStyle(.hiddenTitleBar)
        .windowResizability(.automatic)
        .defaultPosition(.center)

        MenuBarExtra("Mole", systemImage: "terminal.fill") {
            VStack(alignment: .leading, spacing: 6) {
                Text("Mole")
                    .font(MoleTheme.mono.weight(.bold))
                if healthScore > 0 {
                    Text("Health: \(healthScore)")
                        .font(MoleTheme.monoSmall)
                        .foregroundColor(MoleTheme.muted)
                }
                Divider()
                Button("Open Mole") {
                    NSApp.activate(ignoringOtherApps: true)
                    if let window = NSApp.windows.first {
                        window.makeKeyAndOrderFront(nil)
                    }
                }
                Button("Clean (dry run)") {
                    let r = CommandRunner()
                    r.run(["clean"], dryRun: true)
                }
                Divider()
                Button("Quit") {
                    NSApp.terminate(nil)
                }
            }
            .padding(8)
        }
        .menuBarExtraStyle(.window)
    }
}