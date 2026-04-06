import Foundation

struct RoutineStep: Identifiable, Codable {
    let id: UUID
    let period: String
    let order: Int
    let title: String
    let ingredient: String
    let reason: String

    init(period: String, order: Int, title: String, ingredient: String, reason: String) {
        self.id = UUID()
        self.period = period
        self.order = order
        self.title = title
        self.ingredient = ingredient
        self.reason = reason
    }
}
