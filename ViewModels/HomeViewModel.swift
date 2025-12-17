import Foundation
import SwiftUI

@MainActor
class HomeViewModel: ObservableObject {
    @Published var todayMinutes: Int = 42
    @Published var todayScore: Int = 75
    @Published var todaySessions: Int = 3
    @Published var streak: Int = 5
    
    init() {
        // Using dummy data for now
        // Will wire real data later
    }
}
