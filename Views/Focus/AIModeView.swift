import SwiftUI

struct AIModeView: View {
    @ObservedObject var viewModel: FocusViewModel
    let onStartFocus: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            // Multiline text input
            TextField("What's on your mind?", text: $viewModel.brainDump, axis: .vertical)
                .textFieldStyle(.plain)
                .padding()
                .background(Theme.cardBackground)
                .cornerRadius(12)
                .frame(minHeight: 120)
                .lineLimit(5...10)
            
            // "Let Levoro choose my task" button
            Button(action: {
                Task {
                    await viewModel.requestAISuggestion()
                }
            }) {
                HStack {
                    if viewModel.isLoadingAI {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .black))
                    } else {
                        Text("Let Levoro choose my task")
                            .fontWeight(.semibold)
                    }
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(.black)
                .padding()
                .background(Theme.warmGradient)
                .cornerRadius(12)
            }
            .disabled(viewModel.isLoadingAI || viewModel.brainDump.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
            .animation(.easeInOut(duration: 0.2), value: viewModel.isLoadingAI)
            
            // Show suggestion if available
            if let suggestion = viewModel.aiSuggestion {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Suggested task:")
                        .font(.caption)
                        .foregroundColor(Theme.textSecondary)
                    Text(suggestion)
                        .font(.body)
                        .foregroundColor(Theme.textPrimary)
                        .padding()
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Theme.cardBackground)
                        .cornerRadius(12)
                }
            }
            
            // Duration chips
            VStack(alignment: .leading, spacing: 12) {
                Text("Duration")
                    .font(.subheadline)
                    .foregroundColor(Theme.textSecondary)
                HStack(spacing: 12) {
                    ForEach([15, 30, 60], id: \.self) { minutes in
                        DurationChip(
                            minutes: minutes,
                            isSelected: viewModel.selectedDuration == minutes
                        ) {
                            viewModel.selectedDuration = minutes
                        }
                    }
                }
            }
            
            // Category chips
            VStack(alignment: .leading, spacing: 12) {
                Text("Category")
                    .font(.subheadline)
                    .foregroundColor(Theme.textSecondary)
                HStack(spacing: 12) {
                    ForEach(Category.allCases) { category in
                        CategoryChip(
                            category: category,
                            isSelected: viewModel.selectedCategory == category
                        ) {
                            viewModel.selectedCategory = category
                        }
                    }
                }
            }
            
            // Primary button
            Button(action: {
                viewModel.startFocus()
                onStartFocus()
            }) {
                Text("Start \(viewModel.selectedDuration) min focus")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.black)
                    .padding()
                    .background(Theme.warmGradient)
                    .cornerRadius(12)
            }
            .disabled(viewModel.taskText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty || viewModel.isLoadingAI)
        }
    }
}
