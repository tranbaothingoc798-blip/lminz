import SwiftUI

struct RoutineView: View {
    @State private var vm = RoutineViewModel()

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("YOUR ROUTINE").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.textTertiary)
            Picker("Period", selection: $vm.selection) {
                Text("AM").tag("AM")
                Text("PM").tag("PM")
            }.pickerStyle(.segmented)
            ForEach(vm.steps.filter { $0.period == vm.selection }) { step in
                VStack(alignment: .leading) {
                    Text("\(step.order). \(step.title)").bold()
                    Text(step.ingredient).foregroundStyle(DS.Colors.accent)
                    Text(step.reason).font(DS.Typography.body2()).foregroundStyle(DS.Colors.textSecondary)
                }
                .padding().background(DS.Colors.surface).clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
            }
            Spacer()
        }
        .padding(20)
        .obsidianScreen()
    }
}
