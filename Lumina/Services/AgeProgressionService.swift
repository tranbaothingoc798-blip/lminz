import Foundation

struct AgeProgressionService {
    func generateProgressions(for imageData: Data, userAge: Int) async throws -> (Data?, Data?, Data?) {
        try await Task.sleep(for: .seconds(1.2))
        return (imageData, imageData, imageData)
    }
}
