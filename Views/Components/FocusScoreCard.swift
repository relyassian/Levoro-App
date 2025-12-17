import SwiftUI

struct FocusScoreCard: View {
    let score: Int
    
    var body: some View {
        VStack(spacing: 8) {
            Text("Focus Score")
                .font(.subheadline)
                .foregroundColor(Theme.textSecondary)
            
            Text("\(score)")
                .font(.system(size: 48, weight: .bold))
                .foregroundColor(Theme.textPrimary)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 24)
        .background(Theme.cardBackground)
        .cornerRadius(16)
    }
}
