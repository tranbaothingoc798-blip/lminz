import SwiftUI

struct SkinTypeSelectionView: View {
    @Bindable var vm: OnboardingViewModel
    let onContinue: () -> Void
    let onBack: () -> Void

    private let options = [("Oily", "sun.max"), ("Dry", "drop.degreesign"), ("Combination", "arrow.triangle.branch"), ("Sensitive", "leaf"), ("Normal", "drop")]

    var body: some View {
        OnboardingScaffold(step: 6, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("What's your skin type?").font(DS.Typography.editorialMedium())
                ForEach(options, id: \.0) { option in
                    SelectionCard(title: option.0, symbol: option.1, selected: vm.profile.skinType == option.0, mode: .radio) {
                        vm.profile.skinType = option.0
                    }
                }
                LuminaButton(title: "CONTINUE", isDisabled: vm.profile.skinType.isEmpty, action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
