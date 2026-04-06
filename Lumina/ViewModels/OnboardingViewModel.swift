import Foundation
import Observation

@Observable
final class OnboardingViewModel {
    var page = 0
    var profile = UserProfile()

    func next() { page = min(page + 1, 9) }
    func back() { page = max(page - 1, 0) }
}
