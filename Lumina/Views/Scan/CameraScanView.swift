import SwiftUI

struct CameraScanView: View {
    @State private var vm = CameraViewModel()
    var onCaptured: (Data) -> Void

    var body: some View {
        ZStack {
            DS.Colors.background.ignoresSafeArea()
            VStack {
                HStack { Image(systemName: "xmark"); Spacer(); Text("LUMINA").font(DS.Typography.displaySmall()).tracking(6); Spacer(); Text("READY").font(DS.Typography.label()).foregroundStyle(DS.Colors.success) }
                    .foregroundStyle(DS.Colors.textSecondary)
                    .padding(.horizontal, 20)
                Spacer()
                FaceOverlayView(aligned: vm.alignmentState == .aligned || vm.alignmentState == .ready)
                Text(vm.stability > 0.95 ? "HOLD STILL" : "ALIGN YOUR FACE").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(vm.stability > 0.95 ? DS.Colors.accent : DS.Colors.textSecondary)
                ProgressView(value: vm.stability).tint(DS.Colors.accent).padding(.horizontal, 80)
                Spacer()
                Button {
                    HapticManager.medium()
                    onCaptured(Data())
                } label: {
                    Circle().stroke(DS.Colors.accent, lineWidth: 2).frame(width: 64, height: 64).overlay(Image(systemName: "camera.fill").foregroundStyle(DS.Colors.accent))
                }
                Text("PRECISION DERMATOLOGY SCAN V.2").font(DS.Typography.displaySmall()).tracking(3).foregroundStyle(DS.Colors.textTertiary).padding(.top, 16)
            }
        }
        .onAppear {
            Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { _ in vm.tick() }
        }
    }
}
