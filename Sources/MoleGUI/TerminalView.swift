import SwiftUI

struct TerminalOutputView: View {
    let text: String
    var body: some View {
        ScrollViewReader { proxy in
            ScrollView {
                Text(text.isEmpty ? " " : text)
                    .font(MoleTheme.monoSmall)
                    .foregroundColor(MoleTheme.text)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .textSelection(.enabled)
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