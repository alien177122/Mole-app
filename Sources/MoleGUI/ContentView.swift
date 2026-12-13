import SwiftUI

struct ContentView: View {
    @State private var selection: Section = .dashboard
    @AppStorage("appLanguage") private var appLanguage: String = "system"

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
                    Button {
                        selection = sec
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: sec.icon)
                                .frame(width: 18)
                            Text(sec.title)
                                .font(MoleTheme.mono)
                            Spacer()
                        }
                        .padding(.horizontal, 12)
                        .padding(.vertical, 8)
                        .background(selection == sec ? MoleTheme.accentSoft : Color.clear)
                        .foregroundColor(selection == sec ? MoleTheme.accent : MoleTheme.text)
                        .cornerRadius(6)
                    }
                    .buttonStyle(.plain)
                    .padding(.horizontal, 8)
                }
                Spacer()
                VStack(alignment: .leading, spacing: 8) {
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
                    .font(MoleTheme.monoSmall)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    Text("v1.77.0")
                        .font(MoleTheme.monoSmall)
                        .foregroundColor(MoleTheme.muted)
                }
                .padding(12)
            }
            .frame(width: 200)
            .background(MoleTheme.panel)

            Divider().background(MoleTheme.border)

            Group {
                switch selection {
                case .dashboard: DashboardView()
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
        }
        .frame(minWidth: 780, minHeight: 520)
        .background(MoleTheme.background)
    }
}