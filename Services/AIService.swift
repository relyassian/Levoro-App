import Foundation

protocol AIService {
    func suggestTask(from brainDump: String) async throws -> String
}
