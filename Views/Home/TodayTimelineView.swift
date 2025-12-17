import SwiftUI

struct TodayTimelineView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Today")
                .font(.headline)
                .foregroundColor(Theme.textPrimary)
                .padding(.horizontal)
            
            // Placeholder rectangles for timeline
            HStack(spacing: 8) {
                ForEach(0..<5) { _ in
                    RoundedRectangle(cornerRadius: 8)
                        .fill(Theme.cardBackground)
                        .frame(height: 60)
                }
            }
            .padding(.horizontal)
        }
    }
}
