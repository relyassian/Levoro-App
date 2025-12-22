import SwiftUI

struct CompletionView: View {
    @ObservedObject var viewModel: FocusViewModel
    @Environment(\.dismiss) var dismiss
    
    private var actualMinutes: Int {
        guard let startDate = viewModel.sessionStartDate else { return 0 }
        let elapsed = Date().timeIntervalSince(startDate)
        return max(1, Int(elapsed / 60))
    }
    
    var body: some View {
        ZStack {
            Theme.background
                .ignoresSafeArea()
            
            VStack(spacing: 32) {
                Spacer()
                
                // Completion message
                VStack(spacing: 16) {
                    Text("You focused for \(actualMinutes) minute\(actualMinutes == 1 ? "" : "s")")
                        .font(.title)
                        .foregroundColor(Theme.textPrimary)
                        .multilineTextAlignment(.center)
                    
                    Text("How did it go?")
                        .font(.title3)
                        .foregroundColor(Theme.textSecondary)
                }
                .padding(.horizontal)
                
                Spacer()
                
                // Outcome buttons
                VStack(spacing: 16) {
                    ForEach(Outcome.allCases, id: \.self) { outcome in
                        Button(action: {
                            viewModel.completeSession(outcome: outcome)
                            dismiss()
                        }) {
                            Text(outcome.rawValue)
                                .font(.headline)
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Theme.warmGradient)
                                .cornerRadius(12)
                        }
                    }
                }
                .padding(.horizontal)
                
                Spacer()
            }
            .padding(.vertical, 40)
        }
    }
}
