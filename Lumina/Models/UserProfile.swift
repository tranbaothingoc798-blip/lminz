import Foundation
import SwiftData

@Model
final class UserProfile {
    var age: Int
    var ageRange: String
    var skinType: String
    var skinConcerns: [String]
    var discoverySource: String
    var hasCompletedOnboarding: Bool
    var isPremium: Bool
    var currentStreak: Int
    var longestStreak: Int
    var lastScanDate: Date?
    var totalScans: Int
    var createdAt: Date

    init() {
        self.age = 0
        self.ageRange = ""
        self.skinType = ""
        self.skinConcerns = []
        self.discoverySource = ""
        self.hasCompletedOnboarding = false
        self.isPremium = false
        self.currentStreak = 0
        self.longestStreak = 0
        self.totalScans = 0
        self.createdAt = Date()
    }
}
