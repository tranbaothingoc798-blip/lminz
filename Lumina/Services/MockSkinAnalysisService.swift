import Foundation

struct DedicatedMockSkinAnalysisService: SkinAnalysisServicing {
    func analyze(imageData: Data, userAge: Int) async throws -> SkinAnalysisResponse {
        MockSkinAnalysisService().mockResponse(userAge: userAge)
    }
}
