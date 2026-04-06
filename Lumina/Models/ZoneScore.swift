import Foundation

struct ZoneScore: Codable, Identifiable {
    var id: String { zone.rawValue }
    let zone: FaceZone
    let score: Int
    let confidence: Double
    let findings: [String]
    let ageDifference: Int

    enum FaceZone: String, Codable, CaseIterable {
        case forehead = "Forehead"
        case underEyes = "Under-Eyes"
        case cheeks = "Cheeks"
        case jawline = "Jawline"
        case lips = "Lips & Mouth"
    }

    var status: ZoneStatus {
        if ageDifference <= -2 { return .good }
        if ageDifference <= 2 { return .moderate }
        return .attention
    }

    enum ZoneStatus: String, Codable {
        case good, moderate, attention
    }
}
