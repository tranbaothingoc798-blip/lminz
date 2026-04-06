import SwiftUI

struct MeasurementScreenView: View {
    let onContinue: () -> Void
    let onBack: () -> Void

    var body: some View {
        OnboardingScaffold(step: 3, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("LUMINA MEASUREMENT SYSTEM").font(DS.Typography.displaySmall()).tracking(3).foregroundStyle(DS.Colors.textTertiary)
                Text("What We Measure").font(DS.Typography.editorialMedium())
                RoundedRectangle(cornerRadius: DS.Radius.md).stroke(DS.Colors.border, lineWidth: 1).frame(height: 220)
                ForEach(["Surface Smoothness", "Pore Visibility", "Roughness Index"], id: \.self) { row in
                    HStack { Text(row); Spacer(); Image(systemName: "chevron.right") }
                        .padding().frame(height: 50).background(DS.Colors.surface).clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm))
                }
                LuminaButton(title: "CONTINUE", action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
