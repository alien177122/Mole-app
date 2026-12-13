import SwiftUI

struct ContentView: View {
    @State private var selection: Section = .dashboard
    @AppStorage("appLanguage") private var appLanguage: String = "system"
    @AppStorage("themeMode") private var themeMode: String = "system"

    enum Section: String, CaseIterable, Identifiable {
        case dashboard = "dashboard"
        case clean = "clean"
        case uninstall = "uninstall"
        case optimize = "optimize"
        case analyze = "analyze"
        case status = "status"
        case purge = "purge"
        var id: String { rawValue }
        var title: String {
            switch self {
            case .dashboard: return L10n.string("nav.dashboard")
            case .clean: return L10n.string("nav.clean")
            case .uninstall: return L10n.string("nav.uninstall")
            case .optimize: return L10n.string("nav.optimize")
            case .analyze: return L10n.string("nav.analyze")
            case .status: return L10n.string("nav.status")
            case .purge: return L10n.string("nav.purge")
            }
        }
        var icon: String {
            switch self {
            case .dashboard: return "terminal"
            case .clean: return "trash"
            case .uninstall: return "xmark.bin"
            case .optimize: return "bolt"
            case .analyze: return "chart.bar"
            case .status: return "heart"
            case .purge: return "folder.badge.minus"
            }
        }
    }

    var body: some View {
        HStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 2) {
                HStack {
                    Text("MOLE")
                        .font(MoleTheme.monoTitle)
                        .foregroundColor(MoleTheme.accent)
                    Spacer()
                }
                .padding(.horizontal, 16)
                .padding(.top, 18)
                .padding(.bottom, 12)

                ForEach(Section.allCases) { sec in
                    SidebarRow(section: sec, isSelected: selection == sec) {
                        selection = sec
                    }
                    .padding(.horizontal, 8)
                }
                Spacer()
                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 6) {
                        Image(systemName: "globe")
                            .font(.caption2)
                            .foregroundColor(MoleTheme.muted)
                        Picker("", selection: $appLanguage) {
                            Text("System").tag("system")
                            Text("English").tag("en")
                            Text("Русский").tag("ru")
                            Text("Español").tag("es")
                            Text("Français").tag("fr")
                            Text("Deutsch").tag("de")
                            Text("中文").tag("zh-Hans")
                        }
                        .pickerStyle(.menu)
                        .font(.caption2)
                        .frame(width: 96)

                        Image(systemName: "circle.lefthalf.filled")
                            .font(.caption2)
                            .foregroundColor(MoleTheme.muted)
                        Picker("", selection: $themeMode) {
                            Text("System").tag("system")
                            Text("Light").tag("light")
                            Text("Dark").tag("dark")
                        }
                        .pickerStyle(.menu)
                        .font(.caption2)
                        .frame(width: 72)
                    }
                    Text("v1.77.0")
                        .font(MoleTheme.monoSmall)
                        .foregroundColor(MoleTheme.muted)
                }
                .padding(12)
            }
            .frame(width: 220)
            .background(MoleTheme.panel)

            Divider().background(MoleTheme.border)

            Group {
                switch selection {
                case .dashboard: DashboardView(selection: $selection)
                case .clean: CleanView()
                case .uninstall: UninstallView()
                case .optimize: OptimizeView()
                case .analyze: AnalyzeView()
                case .status: StatusView()
                case .purge: PurgeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(MoleTheme.background)
            .transition(.opacity.combined(with: .move(edge: .trailing)))
            .animation(.easeInOut(duration: 0.2), value: selection)
        }
        .frame(minWidth: 780, minHeight: 520)
        .background(MoleTheme.background)
        .preferredColorScheme(themeMode == "system" ? nil : (themeMode == "dark" ? .dark : .light))
    }
}

struct SidebarRow: View {
    let section: ContentView.Section
    let isSelected: Bool
    let action: () -> Void
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 10) {
                Image(systemName: section.icon)
                    .frame(width: 18)
                Text(section.title)
                    .font(MoleTheme.mono)
                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? MoleTheme.accentSoft : (hovered ? MoleTheme.panel : Color.clear))
            .foregroundColor(isSelected ? MoleTheme.accent : MoleTheme.text)
            .cornerRadius(6)
            .scaleEffect(hovered ? 1.02 : 1.0)
        }
        .buttonStyle(.plain)
        .onHover { hovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: hovered)
    }
}