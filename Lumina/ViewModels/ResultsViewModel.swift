import Foundation
import Observation

@Observable
final class ResultsViewModel {
    var displayedSkinAge = 0

    func animate(to target: Int) async {
        displayedSkinAge = 0
        let steps = max(target, 1)
        for i in 0...steps {
            displayedSkinAge = i
            try? await Task.sleep(for: .milliseconds(20))
        }
    }
}
