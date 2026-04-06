import SwiftUI

struct TimelineDashboardView: View {
    @State private var vm = TimelineViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("SKIN JOURNEY").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.textTertiary)
            Text("Recent Scans").font(DS.Typography.heading())
            List(vm.points, id: \.0) { point in
                HStack {
                    Text(point.0, style: .date)
                    Spacer()
                    Text("\(point.1)")
                }
                .listRowBackground(DS.Colors.surface)
            }
            .scrollContentBackground(.hidden)
        }
        .padding(20)
        .obsidianScreen()
    }
}
