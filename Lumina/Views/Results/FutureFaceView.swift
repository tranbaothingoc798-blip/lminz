import SwiftUI

struct FutureFaceView: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(["+5 YEARS", "+10 YEARS", "+20 YEARS"], id: \.self) { tag in
                    VStack { RoundedRectangle(cornerRadius: DS.Radius.lg).fill(DS.Colors.surfaceElevated).frame(width: 180, height: 220); Text(tag).font(DS.Typography.displaySmall()).tracking(2) }
                        .padding().background(DS.Colors.surface).overlay(RoundedRectangle(cornerRadius: DS.Radius.lg).stroke(DS.Colors.gold, lineWidth: 1))
                }
            }
        }
    }
}
