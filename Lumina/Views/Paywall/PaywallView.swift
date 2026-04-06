import SwiftUI

struct PaywallView: View {
    @State private var vm = SubscriptionViewModel()

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 12) {
                Text("FULL REPORT").font(DS.Typography.displaySmall()).tracking(4).foregroundStyle(DS.Colors.gold)
                Text("Unlock Your Complete Skin Report").font(DS.Typography.editorialMedium())
                ForEach(vm.service.productIDs, id: \.self) { id in
                    Button {
                        vm.selectedProduct = id
                    } label: {
                        HStack {
                            Text(id.replacingOccurrences(of: "com.lumina.", with: "").uppercased())
                            Spacer()
                            Image(systemName: vm.selectedProduct == id ? "largecircle.fill.circle" : "circle")
                        }.padding()
                    }
                    .buttonStyle(.plain)
                    .background(DS.Colors.surface)
                    .overlay(RoundedRectangle(cornerRadius: DS.Radius.md).stroke(vm.selectedProduct == id ? DS.Colors.accent : DS.Colors.border, lineWidth: 1.5))
                    .clipShape(RoundedRectangle(cornerRadius: DS.Radius.md))
                }
                LuminaButton(title: "START FREE TRIAL") {}
            }.padding(20)
        }.obsidianScreen()
    }
}
