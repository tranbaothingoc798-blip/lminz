import SwiftUI

struct ContentView: View {
    @State private var profile = UserProfile()
    @State private var selectedTab: LuminaTab = .scan
    @State private var showAnalysis = false
    @State private var latestResult: SkinAnalysisResponse?

    var body: some View {
        Group {
            if !profile.hasCompletedOnboarding {
                OnboardingContainerView { builtProfile in
                    profile = builtProfile
                }
            } else if showAnalysis, let latestResult {
                ZoneBreakdownView(zones: latestResult.zones)
            } else {
                ZStack(alignment: .bottom) {
                    currentTab
                    LuminaTabBar(selected: $selectedTab)
                }
            }
        }
        .preferredColorScheme(.dark)
    }

    @ViewBuilder
    private var currentTab: some View {
        switch selectedTab {
        case .scan:
            CameraScanView { data in
                showAnalysis = true
                Task {
                    let result = try? await SkinAnalysisService().analyze(imageData: data, userAge: max(profile.age, 28))
                    await MainActor.run { latestResult = result }
                }
            }
        case .results:
            HeroResultView(userAge: max(profile.age, 28), skinAge: latestResult?.overallSkinAge ?? 31)
        case .routine:
            RoutineView()
        case .profile:
            ProfileView()
        }
    }
}

#Preview {
    ContentView()
}
