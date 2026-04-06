import SwiftUI

struct ZoneBreakdownView: View {
    let zones: [ZoneScore]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("ZONE ANALYSIS").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.textTertiary)
                Text("Your Skin Zones").font(DS.Typography.heading())
                ForEach(Array(zones.enumerated()), id: \.element.id) { idx, zone in
                    HStack {
                        VStack(alignment: .leading) {
                            Text(zone.zone.rawValue).bold()
                            Text(zone.ageDifference <= 0 ? "\(abs(zone.ageDifference)) years younger" : "\(zone.ageDifference) years older").font(DS.Typography.body2()).foregroundStyle(DS.Colors.textSecondary)
                        }
                        Spacer()
                        Text("\(zone.score)").font(DS.Typography.dataMedium())
                    }
                    .padding().background(DS.Colors.surface)
                    .overlay(RoundedRectangle(cornerRadius: DS.Radius.md).stroke(DS.Colors.border, lineWidth: 1))
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
                    .transition(.move(edge: .bottom).combined(with: .opacity))
                    .animation(.easeOut.delay(Double(idx) * 0.08), value: zones.count)
                }
            }.padding(20)
        }.obsidianScreen()
    }
}
