import SwiftUI

struct ManualModeView: View {
    @ObservedObject var viewModel: FocusViewModel
    let onStartFocus: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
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
            
            // Text field
            TextField("What will you focus on?", text: $viewModel.taskText, axis: .vertical)
                .textFieldStyle(.plain)
                .padding()
                .background(Theme.cardBackground)
                .cornerRadius(12)
                .frame(minHeight: 80)
                .lineLimit(3...6)
            
            // Primary button
            Button(action: {
                viewModel.startFocus()
                onStartFocus()
            }) {
                Text("Start focus")
                    .fontWeight(.semibold)
                    .frame(maxWidth: .infinity)
                    .foregroundColor(.black)
                    .padding()
                    .background(Theme.warmGradient)
                    .cornerRadius(12)
            }
            .disabled(viewModel.taskText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
        }
    }
}
