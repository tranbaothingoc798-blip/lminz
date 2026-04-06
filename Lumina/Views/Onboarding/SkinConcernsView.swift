import SwiftUI

struct SkinConcernsView: View {
    @Bindable var vm: OnboardingViewModel
    let onContinue: () -> Void
    let onBack: () -> Void

    private let options = [
        ("My skin looks tired and dull", "moon.zzz"),
        ("Visible pores and texture", "circle.grid.3x3"),
        ("Fine lines appearing too early", "line.3.horizontal.decrease"),
        ("Dark circles that won't go away", "eye"),
        ("I don't know what products to use", "questionmark.circle"),
        ("Nothing I try seems to work", "arrow.counterclockwise")
    ]

    var body: some View {
        OnboardingScaffold(step: 8, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("What Bothers You Most About Your Skin?").font(DS.Typography.editorialMedium())
                ForEach(options, id: \.0) { option in
                    let selected = vm.profile.skinConcerns.contains(option.0)
                    SelectionCard(title: option.0, symbol: option.1, selected: selected, mode: .checkbox) {
                        if selected { vm.profile.skinConcerns.removeAll { $0 == option.0 } } else { vm.profile.skinConcerns.append(option.0) }
                    }
                }
                LuminaButton(title: "CONTINUE", isDisabled: vm.profile.skinConcerns.isEmpty, action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
