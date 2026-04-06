import Foundation
import Observation

@Observable
final class SubscriptionViewModel {
    var selectedProduct = "com.lumina.monthly"
    let service = SubscriptionService()
}
