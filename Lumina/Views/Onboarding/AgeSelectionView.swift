import SwiftUI

struct AgeSelectionView: View {
    @Bindable var vm: OnboardingViewModel
    let onContinue: () -> Void
    let onBack: () -> Void

    private let options = [("18–24", 21, "leaf"), ("25–34", 30, "leaf.fill"), ("35–44", 40, "tree"), ("45+", 50, "sparkles")]

    var body: some View {
        OnboardingScaffold(step: 7, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("How old are you?").font(DS.Typography.editorialMedium())
                ForEach(options, id: \.0) { option in
                    SelectionCard(title: option.0, symbol: option.2, selected: vm.profile.ageRange == option.0, mode: .radio) {
                        vm.profile.ageRange = option.0
                        vm.profile.age = option.1
                    }
                }
                LuminaButton(title: "CONTINUE", isDisabled: vm.profile.ageRange.isEmpty, action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
