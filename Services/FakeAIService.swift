import Foundation

class FakeAIService: AIService {
    func suggestTask(from brainDump: String) async throws -> String {
        // Simulate network delay
        try await Task.sleep(nanoseconds: 1_500_000_000) // 1.5 seconds
        
        // Return hard-coded suggestion
        return "Complete the quarterly report and review budget allocations"
    }
}
