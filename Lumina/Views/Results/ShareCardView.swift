import SwiftUI

struct ShareCardView: View {
    var body: some View {
        LinearGradient(colors: [DS.Colors.background, DS.Colors.surface], startPoint: .top, endPoint: .bottom)
            .overlay(Text("LUMINA").font(DS.Typography.displayMedium()).tracking(8))
            .ignoresSafeArea()
    }
}
