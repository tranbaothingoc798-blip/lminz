import SwiftUI

struct CredibilityScreenView: View {
    let onContinue: () -> Void
    let onBack: () -> Void

    var body: some View {
        OnboardingScaffold(step: 2, showBack: true, onBack: onBack) {
            VStack(spacing: 16) {
                Text("CLINICAL TECHNOLOGY").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.textTertiary)
                Text("Dermatologist-Level Analysis on Your Phone").font(DS.Typography.editorialMedium()).multilineTextAlignment(.center)
                Text("Our AI measures 200+ skin markers invisible to the naked eye.").font(DS.Typography.body2()).foregroundStyle(DS.Colors.textSecondary).multilineTextAlignment(.center)
                RoundedRectangle(cornerRadius: DS.Radius.md).fill(DS.Colors.surface).frame(height: 180)
                LuminaButton(title: "CONTINUE", action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
