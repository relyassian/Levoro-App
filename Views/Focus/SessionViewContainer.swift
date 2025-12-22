import SwiftUI

struct SessionViewContainer: View {
    @ObservedObject var viewModel: FocusViewModel
    @Environment(\.dismiss) var dismiss
    @State private var showCompletion = false
    
    var body: some View {
        ZStack {
            if viewModel.showCompletion {
                CompletionView(viewModel: viewModel)
                    .onDisappear {
                        // Return to Home when completion is dismissed
                        dismiss()
                    }
            } else {
                SessionView(viewModel: viewModel)
            }
        }
        .onChange(of: viewModel.showCompletion) { oldValue, newValue in
            if newValue {
                showCompletion = true
            }
        }
    }
}
