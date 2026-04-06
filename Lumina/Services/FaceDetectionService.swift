import Foundation

enum FaceAlignmentState {
    case notDetected
    case misaligned
    case aligned
    case ready
}

struct FaceDetectionService {
    func checkAlignment() -> FaceAlignmentState {
        [.notDetected, .misaligned, .aligned, .ready].randomElement() ?? .notDetected
    }
}
