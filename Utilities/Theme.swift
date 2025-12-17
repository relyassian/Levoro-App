import SwiftUI

struct Theme {
    // Colors
    static let background = Color(red: 0.1, green: 0.1, blue: 0.12)
    static let cardBackground = Color(red: 0.15, green: 0.15, blue: 0.18)
    static let tealAccent = Color(red: 0.2, green: 0.8, blue: 0.8)
    static let warmGradientStart = Color(red: 1.0, green: 0.6, blue: 0.4)
    static let warmGradientEnd = Color(red: 1.0, green: 0.8, blue: 0.5)
    static let textPrimary = Color.white
    static let textSecondary = Color(white: 0.7)
    
    // Gradients
    static var warmGradient: LinearGradient {
        LinearGradient(
            colors: [warmGradientStart, warmGradientEnd],
            startPoint: .topLeading,
            endPoint: .bottomTrailing
        )
    }
    
    // Button Styles
    // Will be applied via modifiers when needed
}
