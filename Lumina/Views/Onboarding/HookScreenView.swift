import SwiftUI

struct HookScreenView: View {
    let onContinue: () -> Void

    var body: some View {
        OnboardingScaffold(step: 1) {
            VStack(alignment: .leading, spacing: 16) {
                Text("LUMINA").font(DS.Typography.displaySmall()).tracking(6).foregroundStyle(DS.Colors.textSecondary)
                RoundedRectangle(cornerRadius: DS.Radius.lg).fill(LinearGradient(colors: [DS.Colors.surfaceElevated, DS.Colors.background], startPoint: .top, endPoint: .bottom)).frame(height: 340).overlay(Text("onboarding_hero").foregroundStyle(DS.Colors.textTertiary))
                Text("Your Skin Has Never Been Truly Analysed").font(DS.Typography.editorialLarge())
                Text("Most skincare is guesswork. Lumina uses AI to read your skin at a cellular level — so your routine actually works.").font(DS.Typography.body2()).foregroundStyle(DS.Colors.textSecondary)
            }.padding(.horizontal, 20)
            LuminaButton(title: "DISCOVER YOUR SKIN AGE", action: onContinue)
        }
    }
}
