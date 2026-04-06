import SwiftUI

extension View {
    func obsidianScreen() -> some View {
        self
            .background(DS.Colors.background.ignoresSafeArea())
            .foregroundStyle(DS.Colors.textPrimary)
    }
}
