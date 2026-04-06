import SwiftUI

struct ProfileView: View {
    var body: some View {
        VStack(spacing: 12) {
            Circle().fill(DS.Colors.surface).frame(width: 88, height: 88)
            Text("MEMBER SINCE").font(DS.Typography.displaySmall()).tracking(3).foregroundStyle(DS.Colors.textTertiary)
            Spacer()
        }.padding(20).obsidianScreen()
    }
}
