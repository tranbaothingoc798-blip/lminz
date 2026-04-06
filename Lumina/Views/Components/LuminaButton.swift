import SwiftUI

struct LuminaButton: View {
    let title: String
    var isDisabled = false
    var action: () -> Void
    @State private var pressed = false

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(DS.Typography.button())
                .tracking(1.5)
                .textCase(.uppercase)
                .foregroundStyle(DS.Colors.textPrimary)
                .frame(maxWidth: .infinity)
                .frame(height: 52)
                .background(pressed ? DS.Colors.accentPressed : DS.Colors.accent)
                .clipShape(RoundedRectangle(cornerRadius: DS.Radius.button, style: .continuous))
                .shadow(color: .black.opacity(0.3), radius: 12, y: 4)
                .scaleEffect(pressed ? 0.97 : 1)
        }
        .simultaneousGesture(DragGesture(minimumDistance: 0).onChanged { _ in pressed = true }.onEnded { _ in pressed = false })
        .disabled(isDisabled)
        .opacity(isDisabled ? 0.35 : 1)
        .padding(.horizontal, 20)
    }
}
