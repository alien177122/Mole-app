import SwiftUI

struct TerminalOutputView: View {
    let text: String
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                VStack(alignment: .leading, spacing: 8) {
                    Text(text.isEmpty ? " " : text)
                        .font(MoleTheme.monoSmall)
                        .foregroundColor(MoleTheme.text)
                        .textSelection(.enabled)
                    if L10n.currentLanguage != "en" && !text.isEmpty {
                        Divider()
                        Text("--- \(L10n.string("translation")) ---")
                            .font(MoleTheme.monoSmall)
                            .foregroundColor(MoleTheme.muted)
                        Text(Translation.translate(text))
                            .font(MoleTheme.monoSmall)
                            .foregroundColor(MoleTheme.text)
                            .textSelection(.enabled)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .id("bottom")
            }
            .background(MoleTheme.background)
            .onChange(of: text) { _, _ in
                withAnimation { proxy.scrollTo("bottom", anchor: .bottom) }
            }
        }
    }
}

struct RunButton: View {
    let isRunning: Bool
    var label: String = L10n.string("run")
    var runningLabel: String = L10n.string("running")
    let action: () -> Void
    @State private var hovered = false

    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isRunning {
                    ProgressView()
                        .controlSize(.small)
                        .tint(.black)
                }
                Text(isRunning ? runningLabel : label)
                    .font(MoleTheme.mono.weight(.semibold))
                    .foregroundColor(.black)
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 8)
            .background(MoleTheme.accent.opacity(hovered && !isRunning ? 0.85 : 1.0))
            .cornerRadius(6)
            .scaleEffect(hovered && !isRunning ? 1.05 : 1.0)
        }
        .buttonStyle(.plain)
        .disabled(isRunning)
        .onHover { hovered = $0 }
        .animation(.easeInOut(duration: 0.15), value: hovered)
    }
}

struct CommandCard<Content: View>: View {
    let title: String
    let subtitle: String
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(MoleTheme.monoTitle)
                    .foregroundColor(MoleTheme.accent)
                Text(subtitle)
                    .font(MoleTheme.monoSmall)
                    .foregroundColor(MoleTheme.muted)
            }
            content
        }
        .padding(20)
    }
}