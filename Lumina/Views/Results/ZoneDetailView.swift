import SwiftUI

struct ZoneDetailView: View {
    let zone: ZoneScore
    var body: some View { Text(zone.zone.rawValue).obsidianScreen() }
}
