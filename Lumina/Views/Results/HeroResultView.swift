import SwiftUI

struct HeroResultView: View {
    let userAge: Int
    let skinAge: Int
    @State private var vm = ResultsViewModel()

    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                Circle().stroke(DS.Colors.gold, lineWidth: 2).frame(width: 120, height: 120)
                Text("SKIN AGE ANALYSIS").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.textTertiary)
                Text("\(vm.displayedSkinAge)").font(DS.Typography.dataHero()).foregroundStyle(DS.Colors.accent)
                Text("You are \(userAge). Your skin looks \(skinAge).")
                    .font(DS.Typography.body1()).foregroundStyle(DS.Colors.textSecondary)
                Text((skinAge - userAge) >= 0 ? "+\(skinAge-userAge) YEARS" : "−\(abs(skinAge-userAge)) YEARS")
                    .font(DS.Typography.label())
                    .padding(.horizontal, 12).padding(.vertical, 6)
                    .background((skinAge - userAge) >= 0 ? DS.Colors.danger : DS.Colors.success)
                    .clipShape(Capsule())
            }.padding(20)
        }
        .obsidianScreen()
        .task { await vm.animate(to: skinAge) }
    }
}
