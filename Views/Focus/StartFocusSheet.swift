import SwiftUI

struct StartFocusSheet: View {
    @ObservedObject var viewModel: FocusViewModel
    @Environment(\.dismiss) var dismiss
    let onStartFocus: () -> Void
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Mode toggle
                HStack(spacing: 0) {
                    Button(action: {
                        viewModel.mode = .ai
                    }) {
                        Text("AI Mode")
                            .fontWeight(.semibold)
                            .foregroundColor(viewModel.mode == .ai ? .black : Theme.textSecondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(viewModel.mode == .ai ? Theme.warmGradient : Color.clear)
                    }
                    
                    Button(action: {
                        viewModel.mode = .manual
                    }) {
                        Text("Manual")
                            .fontWeight(.semibold)
                            .foregroundColor(viewModel.mode == .manual ? .black : Theme.textSecondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(viewModel.mode == .manual ? Theme.warmGradient : Color.clear)
                    }
                }
                .background(Theme.cardBackground)
                .cornerRadius(12)
                .padding(.horizontal)
                .padding(.top)
                
                // Content based on mode
                ScrollView {
                    if viewModel.mode == .ai {
                        AIModeView(viewModel: viewModel, onStartFocus: onStartFocus)
                            .padding()
                    } else {
                        ManualModeView(viewModel: viewModel, onStartFocus: onStartFocus)
                            .padding()
                    }
                }
            }
            .background(Theme.background)
            .navigationTitle("Start Focus")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        viewModel.reset()
                        dismiss()
                    }
                }
            }
            .onDisappear {
                // Reset state when sheet is dismissed (handles swipe-down dismissal)
                // Note: Reset happens after a brief delay to allow startFocus to read state
                Task { @MainActor in
                    try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
                    viewModel.reset()
                }
            }
        }
    }
}
