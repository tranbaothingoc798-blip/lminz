import SwiftUI

struct ObsidianIcon: View {
    let symbol: String
    var active = false

    var body: some View {
        Image(systemName: symbol)
            .font(.system(size: 20, weight: .light))
            .foregroundStyle(active ? DS.Colors.accent : DS.Colors.textSecondary)
    }
}
