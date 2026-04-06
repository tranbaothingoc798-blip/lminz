import SwiftUI

struct AnalysingView: View {
    @State private var vm = ScanViewModel()
    let imageData: Data
    let userAge: Int
    var onDone: (SkinAnalysisResponse) -> Void

    var body: some View {
        VStack(spacing: 20) {
            RoundedRectangle(cornerRadius: DS.Radius.md).fill(DS.Colors.surface).frame(height: 240)
            ProgressView(value: vm.progress).tint(DS.Colors.accent).scaleEffect(1.2)
            Text("\(Int(vm.progress * 100))%").font(DS.Typography.dataMedium())
            Text("ANALYSING YOUR SKIN...").font(DS.Typography.displaySmall()).tracking(3).foregroundStyle(DS.Colors.textSecondary)
            HStack {
                VStack { Text("INTENSITY").font(DS.Typography.displaySmall()).tracking(2).foregroundStyle(DS.Colors.textTertiary); Text("92.4").foregroundStyle(DS.Colors.accent) }
                Spacer()
                VStack { Text("ACCURACY").font(DS.Typography.displaySmall()).tracking(2).foregroundStyle(DS.Colors.textTertiary); Text("Optimal").foregroundStyle(DS.Colors.success) }
            }
            .padding().background(DS.Colors.surface).clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
            Spacer()
            Text("PRECISION DERMATOLOGY SCAN V.2").font(DS.Typography.displaySmall()).tracking(3).foregroundStyle(DS.Colors.textTertiary)
        }
        .padding(20)
        .obsidianScreen()
        .task {
            await vm.analyze(imageData: imageData, userAge: userAge)
            if let result = vm.result { onDone(result) }
        }
    }
}
