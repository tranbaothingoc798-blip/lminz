import SwiftUI
import SwiftData

@main
struct LuminaApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .preferredColorScheme(.dark)
        }
        .modelContainer(for: [UserProfile.self, ScanResult.self])
    }
}
