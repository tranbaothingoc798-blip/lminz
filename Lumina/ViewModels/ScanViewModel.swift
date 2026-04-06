import Foundation
import Observation

@Observable
final class ScanViewModel {
    var progress: Double = 0
    var result: SkinAnalysisResponse?

    private let service: SkinAnalysisServicing

    init(service: SkinAnalysisServicing = SkinAnalysisService()) {
        self.service = service
    }

    func analyze(imageData: Data, userAge: Int) async {
        for step in 1...10 {
            try? await Task.sleep(for: .milliseconds(250))
            progress = Double(step) / 10
        }
        result = try? await service.analyze(imageData: imageData, userAge: userAge)
    }
}
