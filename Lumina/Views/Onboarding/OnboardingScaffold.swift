import SwiftUI

struct OnboardingScaffold<Content: View>: View {
    let step: Int
    var showBack = false
    var onBack: (() -> Void)?
    @ViewBuilder var content: Content

    var body: some View {
        VStack(spacing: 16) {
            if showBack {
                HStack {
                    Button(action: { onBack?() }) { Image(systemName: "chevron.left").foregroundStyle(DS.Colors.textSecondary) }
                    Spacer()
                }.padding(.horizontal, 20)
            }
            SegmentedProgressBar(current: step, total: 10)
            content
            Spacer(minLength: 0)
        }
        .padding(.top, 10)
        .obsidianScreen()
    }
}
