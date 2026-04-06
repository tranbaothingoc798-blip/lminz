import SwiftUI

struct OnboardingContainerView: View {
    @State private var vm = OnboardingViewModel()
    var onComplete: (UserProfile) -> Void

    var body: some View {
        TabView(selection: $vm.page) {
            HookScreenView { vm.next() }.tag(0)
            CredibilityScreenView(onContinue: vm.next, onBack: vm.back).tag(1)
            MeasurementScreenView(onContinue: vm.next, onBack: vm.back).tag(2)
            SocialProofScreenView(onContinue: vm.next, onBack: vm.back).tag(3)
            PersonalizationIntroView(onContinue: vm.next, onBack: vm.back).tag(4)
            SkinTypeSelectionView(vm: vm, onContinue: vm.next, onBack: vm.back).tag(5)
            AgeSelectionView(vm: vm, onContinue: vm.next, onBack: vm.back).tag(6)
            SkinConcernsView(vm: vm, onContinue: vm.next, onBack: vm.back).tag(7)
            DiscoverySourceView(vm: vm, onContinue: vm.next, onBack: vm.back).tag(8)
            TrustScreenView(vm: vm, onContinue: { onComplete(vm.profile) }, onBack: vm.back).tag(9)
        }
        .tabViewStyle(.page(indexDisplayMode: .never))
        .animation(.easeInOut, value: vm.page)
    }
}
