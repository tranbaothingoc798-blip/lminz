import SwiftUI

struct FaceOverlayView: View {
    var aligned: Bool
    var body: some View {
        ZStack {
            Circle().stroke(aligned ? DS.Colors.scanRingActive : DS.Colors.scanRing, lineWidth: 1).frame(width: 260, height: 320)
            Circle().stroke(DS.Colors.textTertiary.opacity(0.2), lineWidth: 0.5).frame(width: 280, height: 340)
            Circle().stroke(DS.Colors.textTertiary.opacity(0.1), lineWidth: 0.5).frame(width: 300, height: 360)
        }
    }
}
