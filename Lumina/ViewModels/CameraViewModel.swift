import Foundation
import Observation

@Observable
final class CameraViewModel {
    var alignmentState: FaceAlignmentState = .notDetected
    var stability: Double = 0
    var capturedData: Data?
    private let detector = FaceDetectionService()

    func tick() {
        alignmentState = detector.checkAlignment()
        stability = alignmentState == .ready ? min(stability + 0.2, 1) : max(0, stability - 0.3)
    }
}
