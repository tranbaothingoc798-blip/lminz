import SwiftUI

enum LuminaTab: String, CaseIterable { case scan, results, routine, profile }

struct LuminaTabBar: View {
    @Binding var selected: LuminaTab

    var body: some View {
        HStack {
            tab(.scan, "camera.fill")
            tab(.results, "chart.bar.fill")
            tab(.routine, "checklist")
            tab(.profile, "person.fill")
        }
        .padding(.horizontal, 20)
        .frame(height: 80)
        .background(.ultraThinMaterial)
        .overlay(Rectangle().frame(height: 0.5).foregroundStyle(DS.Colors.border), alignment: .top)
    }

    private func tab(_ tab: LuminaTab, _ icon: String) -> some View {
        Button { selected = tab } label: {
            VStack(spacing: 4) {
                Image(systemName: icon)
                Text(tab.rawValue).font(DS.Typography.label()).tracking(1).textCase(.uppercase)
            }
            .foregroundStyle(selected == tab ? DS.Colors.accent : DS.Colors.textTertiary)
            .frame(maxWidth: .infinity)
        }
    }
}
