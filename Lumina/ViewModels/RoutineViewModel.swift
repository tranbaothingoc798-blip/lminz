import Foundation
import Observation

@Observable
final class RoutineViewModel {
    var selection = "AM"
    var steps: [RoutineStep] = RecommendationEngine.buildRoutine(concerns: [])
}
