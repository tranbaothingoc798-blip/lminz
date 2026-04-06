import SwiftUI

struct DiscoverySourceView: View {
    @Bindable var vm: OnboardingViewModel
    let onContinue: () -> Void
    let onBack: () -> Void

    private let options = [("TikTok", "play.rectangle"), ("Instagram", "camera"), ("App Store", "app.badge"), ("Friend", "person.2"), ("Other", "magnifyingglass")]

    var body: some View {
        OnboardingScaffold(step: 9, showBack: true, onBack: onBack) {
            VStack(alignment: .leading, spacing: 12) {
                Text("Where Did You Hear About Lumina?").font(DS.Typography.editorialMedium())
                ForEach(options, id: \.0) { option in
                    SelectionCard(title: option.0, symbol: option.1, selected: vm.profile.discoverySource == option.0, mode: .radio) {
                        vm.profile.discoverySource = option.0
                    }
                }
                LuminaButton(title: "CONTINUE", isDisabled: vm.profile.discoverySource.isEmpty, action: onContinue)
            }.padding(.horizontal, 20)
        }
    }
}
