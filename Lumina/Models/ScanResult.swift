import Foundation
import SwiftData

@Model
final class ScanResult {
    var id: UUID
    var date: Date
    var userAge: Int
    var overallSkinAge: Int
    @Attribute(.externalStorage) var selfieImageData: Data?
    @Attribute(.externalStorage) var futureFace5Data: Data?
    @Attribute(.externalStorage) var futureFace10Data: Data?
    @Attribute(.externalStorage) var futureFace20Data: Data?
    var zonesData: Data?

    init(userAge: Int, overallSkinAge: Int) {
        self.id = UUID()
        self.date = Date()
        self.userAge = userAge
        self.overallSkinAge = overallSkinAge
    }

    var ageDifference: Int { overallSkinAge - userAge }
    var isYounger: Bool { ageDifference < 0 }

    var zones: [ZoneScore] {
        get { (try? JSONDecoder().decode([ZoneScore].self, from: zonesData ?? Data())) ?? [] }
        set { zonesData = try? JSONEncoder().encode(newValue) }
    }
}
