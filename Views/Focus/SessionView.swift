import SwiftUI

struct SessionView: View {
    @ObservedObject var viewModel: FocusViewModel
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Theme.background
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                // Countdown timer (mm:ss)
                Text(formatTime(viewModel.timeRemaining))
                    .font(.system(size: 64, weight: .bold, design: .rounded))
                    .foregroundColor(Theme.textPrimary)
                    .monospacedDigit()
                
                // Task text
                VStack(spacing: 8) {
                    Text(viewModel.taskText)
                        .font(.title2)
                        .foregroundColor(Theme.textPrimary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                    
                    // Category
                    Text(viewModel.selectedCategory.rawValue)
                        .font(.subheadline)
                        .foregroundColor(Theme.textSecondary)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 6)
                        .background(Theme.cardBackground)
                        .cornerRadius(12)
                }
                
                Spacer()
                
                // End session early button
                Button(action: {
                    viewModel.endSessionEarly()
                }) {
                    Text("End session early")
                        .font(.body)
                        .foregroundColor(Theme.textSecondary)
                        .padding(.vertical, 12)
                        .padding(.horizontal, 24)
                        .background(Theme.cardBackground)
                        .cornerRadius(12)
                }
                .padding(.bottom, 40)
            }
        }
    }
    
    private func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }
}
