import SwiftUI

struct SocialProofScreenView: View {
    let onContinue: () -> Void
    let onBack: () -> Void

    var body: some View {
        OnboardingScaffold(step: 4, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Your Skin Can Transform Too").font(DS.Typography.editorialMedium())
                HStack { RoundedRectangle(cornerRadius: DS.Radius.md).fill(DS.Colors.surfaceElevated); RoundedRectangle(cornerRadius: DS.Radius.md).fill(DS.Colors.surfaceElevated) }
                    .frame(height: 140)
                TestimonialCard(quote: "Seeing my skin age drop to 28 has been amazing!", name: "Sophie, 28", duration: "Using Lumina for 8 weeks")
                LazyVGrid(columns: [.init(.flexible()), .init(.flexible())]) {
                    MetricPill(label: "TEXTURE", value: "+36%")
                    MetricPill(label: "HYDRATION", value: "+13%")
                    MetricPill(label: "FINE LINES", value: "−10%")
                    MetricPill(label: "DARK CIRCLES", value: "−20%")
                }
                LuminaButton(title: "BEGIN MY TRANSFORMATION", action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
