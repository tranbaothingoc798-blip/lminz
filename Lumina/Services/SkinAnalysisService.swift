import Foundation

struct SkinAnalysisResponse {
    let overallSkinAge: Int
    let zones: [ZoneScore]
}

protocol SkinAnalysisServicing {
    func analyze(imageData: Data, userAge: Int) async throws -> SkinAnalysisResponse
}

struct SkinAnalysisService: SkinAnalysisServicing {
    func analyze(imageData: Data, userAge: Int) async throws -> SkinAnalysisResponse {
        try await Task.sleep(for: .seconds(2))
        return MockSkinAnalysisService().mockResponse(userAge: userAge)
    }
}

struct MockSkinAnalysisService {
    func mockResponse(userAge: Int) -> SkinAnalysisResponse {
        let zones = ZoneScore.FaceZone.allCases.map {
            ZoneScore(zone: $0,
                      score: Int.random(in: 65...94),
                      confidence: Double.random(in: 0.78...0.96),
                      findings: ["Hydration imbalance", "Early texture changes"],
                      ageDifference: Int.random(in: -3...6))
        }
        return SkinAnalysisResponse(overallSkinAge: userAge + Int.random(in: -4...6), zones: zones)
    }
}
