import SwiftUI

struct HomeView: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Top bar with Levoro logo/name placeholder
                HStack {
                    Text("Levoro")
                        .font(.system(size: 28, weight: .bold))
                        .foregroundColor(Theme.textPrimary)
                    Spacer()
                }
                .padding(.horizontal)
                .padding(.top, 8)
                
                // "Today: X min focused" text
                HStack {
                    Text("Today: \(viewModel.todayMinutes) min focused")
                        .font(.title3)
                        .foregroundColor(Theme.textPrimary)
                    Spacer()
                }
                .padding(.horizontal)
                
                // Today's Focus Score
                FocusScoreCard(score: viewModel.todayScore)
                    .padding(.horizontal)
                
                // Large circular "Start Focus" button
                Button(action: {
                    // TODO: Open Start Focus sheet
                }) {
                    Text("Start Focus")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.black)
                        .frame(width: 200, height: 200)
                        .background(
                            Circle()
                                .fill(Theme.warmGradient)
                        )
                }
                .padding(.vertical, 16)
                
                // Row with three stats
                HStack(spacing: 12) {
                    StatCard(title: "Sessions today", value: "\(viewModel.todaySessions)")
                    StatCard(title: "Focus Score", value: "\(viewModel.todayScore)")
                    StatCard(title: "Streak", value: "\(viewModel.streak)")
                }
                .padding(.horizontal)
                
                // Timeline strip placeholder
                TodayTimelineView()
                    .padding(.top, 8)
            }
            .padding(.vertical)
        }
        .background(Theme.background)
    }
}

#Preview {
    HomeView()
}
