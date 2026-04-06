import SwiftUI

struct SegmentedProgressBar: View {
    let current: Int
    let total: Int

    var body: some View {
        HStack(spacing: 3) {
            ForEach(0..<total, id: \.self) { idx in
                RoundedRectangle(cornerRadius: 1.5)
                    .fill(idx < current ? DS.Colors.accent : DS.Colors.progressTrack)
                    .frame(height: 3)
            }
        }
        .padding(.horizontal, 20)
    }
}
