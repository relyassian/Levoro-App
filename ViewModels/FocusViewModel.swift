import Foundation
import SwiftUI

@MainActor
class FocusViewModel: ObservableObject {
    enum Mode {
        case ai
        case manual
    }
    
    @Published var mode: Mode = .ai {
        didSet {
            // Reset AI-specific state when switching modes
            if mode != oldValue {
                clearAIState()
            }
        }
    }
    @Published var brainDump: String = ""
    @Published var taskText: String = ""
    @Published var selectedDuration: Int = 30
    @Published var selectedCategory: Category = .work
    @Published var isLoadingAI: Bool = false
    @Published var aiSuggestion: String? = nil
    
    private let aiService: AIService
    private var currentAITask: Task<Void, Never>?
    @Published var isStartingFocus: Bool = false
    
    // Timer state
    @Published var timeRemaining: Int = 0 // in seconds
    @Published var isSessionActive: Bool = false
    @Published var sessionStartDate: Date?
    @Published var showCompletion: Bool = false
    private var timer: Timer?
    
    init(aiService: AIService = FakeAIService()) {
        self.aiService = aiService
    }
    
    func requestAISuggestion() async {
        // Prevent concurrent requests
        guard !isLoadingAI else { return }
        guard !brainDump.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        // Cancel any existing request
        currentAITask?.cancel()
        
        isLoadingAI = true
        aiSuggestion = nil
        
        currentAITask = Task {
            do {
                let suggestion = try await aiService.suggestTask(from: brainDump)
                
                // Check if task was cancelled
                guard !Task.isCancelled else { return }
                
                aiSuggestion = suggestion
                taskText = suggestion
            } catch {
                // Check if task was cancelled
                guard !Task.isCancelled else { return }
                
                // For now, just use a fallback
                aiSuggestion = "Focus on your task"
                taskText = "Focus on your task"
            }
            
            isLoadingAI = false
        }
        
        await currentAITask?.value
    }
    
    func startFocus() {
        // Prevent double-tap
        guard !isStartingFocus else { return }
        
        // Validate task text is not empty
        guard !taskText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty else {
            return
        }
        
        isStartingFocus = true
        
        print("Starting focus session:")
        print("  Task: \(taskText)")
        print("  Duration: \(selectedDuration) minutes")
        print("  Category: \(selectedCategory.rawValue)")
        print("  Mode: \(mode == .ai ? "AI" : "Manual")")
        
        // Start timer
        startSession()
        
        // Reset flag after a brief delay to allow dismissal
        Task {
            try? await Task.sleep(nanoseconds: 100_000_000) // 0.1 seconds
            isStartingFocus = false
        }
    }
    
    func startSession() {
        timeRemaining = selectedDuration * 60 // Convert minutes to seconds
        isSessionActive = true
        sessionStartDate = Date()
        showCompletion = false
        
        // Start timer
        timer?.invalidate()
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            if self.timeRemaining > 0 {
                self.timeRemaining -= 1
            } else {
                self.endSession()
            }
        }
        // Ensure timer runs on main run loop
        if let timer = timer {
            RunLoop.main.add(timer, forMode: .common)
        }
    }
    
    func endSessionEarly() {
        endSession()
    }
    
    private func endSession() {
        timer?.invalidate()
        timer = nil
        isSessionActive = false
        showCompletion = true
    }
    
    func completeSession(outcome: Outcome) {
        let actualMinutes = calculateActualMinutes()
        let plannedMinutes = selectedDuration
        
        print("Session completed:")
        print("  Task: \(taskText)")
        print("  Category: \(selectedCategory.rawValue)")
        print("  Planned minutes: \(plannedMinutes)")
        print("  Actual minutes: \(actualMinutes)")
        print("  Outcome: \(outcome.rawValue)")
        
        // Reset session state
        showCompletion = false
        isSessionActive = false
        sessionStartDate = nil
        timeRemaining = 0
    }
    
    private func calculateActualMinutes() -> Int {
        guard let startDate = sessionStartDate else { return 0 }
        let elapsed = Date().timeIntervalSince(startDate)
        return max(1, Int(elapsed / 60)) // At least 1 minute, round down
    }
    
    func cancelAILoading() {
        currentAITask?.cancel()
        currentAITask = nil
        isLoadingAI = false
    }
    
    private func clearAIState() {
        cancelAILoading()
        brainDump = ""
        aiSuggestion = nil
        // Don't clear taskText if switching from AI to Manual (user might want to keep it)
    }
    
    func reset() {
        cancelAILoading()
        brainDump = ""
        taskText = ""
        selectedDuration = 30
        selectedCategory = .work
        aiSuggestion = nil
        isStartingFocus = false
        mode = .ai
        
        // Reset session state
        timer?.invalidate()
        timer = nil
        timeRemaining = 0
        isSessionActive = false
        sessionStartDate = nil
        showCompletion = false
    }
}
