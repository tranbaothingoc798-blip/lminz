import SwiftUI

struct SelectionCard: View {
    enum Mode { case radio, checkbox }
    let title: String
    let symbol: String
    let selected: Bool
    let mode: Mode
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: DS.Spacing.md) {
                ObsidianIcon(symbol: symbol, active: selected)
                Text(title)
                    .font(DS.Typography.body1())
                    .foregroundStyle(DS.Colors.textPrimary)
                Spacer()
                indicator
            }
            .padding(.horizontal, DS.Spacing.md)
            .frame(height: 56)
            .background(DS.Colors.surface)
            .overlay(RoundedRectangle(cornerRadius: DS.Radius.md).stroke(selected ? DS.Colors.accent.opacity(0.5) : DS.Colors.border, lineWidth: 1))
            .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
            .animation(.easeInOut(duration: 0.2), value: selected)
        }
        .buttonStyle(.plain)
    }

    @ViewBuilder private var indicator: some View {
        switch mode {
        case .radio:
            ZStack {
                Circle().stroke(DS.Colors.border, lineWidth: 1.5)
                if selected {
                    Circle().fill(DS.Colors.accent)
                    Circle().fill(.white).frame(width: 8, height: 8)
                }
            }.frame(width: 20, height: 20)
        case .checkbox:
            ZStack {
                RoundedRectangle(cornerRadius: 5).stroke(DS.Colors.border, lineWidth: 1.5)
                if selected {
                    RoundedRectangle(cornerRadius: 5).fill(DS.Colors.accent)
                    Image(systemName: "checkmark").font(.caption2.bold()).foregroundStyle(.white)
                }
            }.frame(width: 20, height: 20)
        }
    }
}
