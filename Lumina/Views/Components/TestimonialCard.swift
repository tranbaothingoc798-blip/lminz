import SwiftUI

struct TestimonialCard: View {
    let quote: String
    let name: String
    let duration: String

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack(spacing: 4) { ForEach(0..<5, id: \.self) { _ in Image(systemName: "star.fill").font(.system(size: 12)).foregroundStyle(DS.Colors.gold) } }
            Text("\"\(quote)\"").font(DS.Typography.body2()).italic().foregroundStyle(DS.Colors.textPrimary)
            HStack {
                Circle().fill(DS.Colors.surfaceElevated).frame(width: 32, height: 32)
                VStack(alignment: .leading) {
                    Text(name).font(DS.Typography.caption().bold())
                    Text(duration).font(DS.Typography.caption()).foregroundStyle(DS.Colors.textSecondary)
                }
            }
        }
        .padding()
        .background(DS.Colors.surface)
        .overlay(RoundedRectangle(cornerRadius: DS.Radius.md).stroke(DS.Colors.border, lineWidth: 1))
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md, style: .continuous))
    }
}
