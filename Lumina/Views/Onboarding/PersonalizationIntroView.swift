import SwiftUI

struct PersonalizationIntroView: View {
    let onContinue: () -> Void
    let onBack: () -> Void

    var body: some View {
        OnboardingScaffold(step: 5, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Let's Build Your Perfect Routine").font(DS.Typography.editorialMedium())
                ForEach(["Quick questions — 30 seconds", "AI skin scan — Instant analysis", "Your custom routine — Personalised plan"], id: \.self) { item in
                    HStack { ObsidianIcon(symbol: "sparkles"); Text(item); Spacer() }
                        .padding().background(DS.Colors.surface)
                        .overlay(RoundedRectangle(cornerRadius: DS.Radius.md).stroke(DS.Colors.border, lineWidth: 1))
                }
                LuminaButton(title: "LET'S GO", action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
