import SwiftUI

struct TrustScreenView: View {
    @Bindable var vm: OnboardingViewModel
    let onContinue: () -> Void
    let onBack: () -> Void
    @State private var liveCount = Int.random(in: 80...200)

    var body: some View {
        OnboardingScaffold(step: 10, showBack: true, onBack: onBack) {
            VStack(spacing: 12) {
                Text("You're in the Right Place").font(DS.Typography.editorialMedium())
                Text("50,000+").font(DS.Typography.dataLarge()).foregroundStyle(DS.Colors.accent)
                Text("Women Improving Their Skin").font(DS.Typography.body2()).foregroundStyle(DS.Colors.textSecondary)
                HStack {
                    statCard("200,000+", "SKIN SCANS")
                    statCard("4.8", "APP STORE")
                }
                HStack(spacing: 8) {
                    Circle().fill(DS.Colors.success).frame(width: 8, height: 8)
                    Text("\(liveCount) women scanned today").font(DS.Typography.caption()).foregroundStyle(DS.Colors.textSecondary)
                }
                .padding(8).background(DS.Colors.surface).clipShape(Capsule())
                TestimonialCard(quote: "I was skeptical, but getting a personalized routine changed everything.", name: "Olivia, 26", duration: "Using Lumina for 3 months")
                LuminaButton(title: "CONTINUE") {
                    vm.profile.hasCompletedOnboarding = true
                    onContinue()
                }
            }.padding(.horizontal, 20)
        }
    }

    private func statCard(_ value: String, _ label: String) -> some View {
        VStack { Text(value).font(DS.Typography.dataMedium()); Text(label).font(DS.Typography.displaySmall()).tracking(2) }
            .frame(maxWidth: .infinity).padding().background(DS.Colors.surface)
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
    }
}
