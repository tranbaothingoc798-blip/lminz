import SwiftUI

struct MetricPill: View {
    let label: String
    let value: String

    var body: some View {
        HStack(spacing: 6) {
            Text(label).font(DS.Typography.displaySmall()).tracking(2)
            Text(value).font(DS.Typography.caption().bold()).foregroundStyle(DS.Colors.success)
        }
        .padding(.horizontal, 8)
        .padding(.vertical, 6)
        .background(DS.Colors.surface)
        .clipShape(RoundedRectangle(cornerRadius: DS.Radius.sm, style: .continuous))
    }
}
