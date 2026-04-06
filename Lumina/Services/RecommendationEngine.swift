import Foundation

enum RecommendationEngine {
    static func buildRoutine(concerns: [String]) -> [RoutineStep] {
        [
            RoutineStep(period: "AM", order: 1, title: "Cleanser", ingredient: "Ceramides", reason: "Supports skin barrier"),
            RoutineStep(period: "AM", order: 2, title: "Serum", ingredient: "Vitamin C", reason: "Targets dullness"),
            RoutineStep(period: "PM", order: 1, title: "Retinoid", ingredient: "Retinal", reason: "Improves fine lines")
        ] + concerns.prefix(1).enumerated().map { index, concern in
            RoutineStep(period: "PM", order: index + 2, title: "Targeted Treatment", ingredient: "Niacinamide", reason: concern)
        }
    }
}
