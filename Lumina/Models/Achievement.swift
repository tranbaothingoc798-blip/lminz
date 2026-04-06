import Foundation

struct Achievement: Identifiable {
    let id = UUID()
    let title: String
    let requirement: Int
    let icon: String
    let unlocked: Bool
}
