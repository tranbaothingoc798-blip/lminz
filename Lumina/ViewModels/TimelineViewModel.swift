import Foundation
import Observation

@Observable
final class TimelineViewModel {
    var points: [(Date, Int)] = (0..<8).map { idx in
        (Calendar.current.date(byAdding: .day, value: -idx * 7, to: .now) ?? .now, Int.random(in: 24...39))
    }.reversed()
}
