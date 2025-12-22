import Foundation

enum Category: String, CaseIterable, Identifiable {
    case work = "Work"
    case study = "Study"
    case admin = "Admin"
    case chores = "Chores"
    case other = "Other"
    
    var id: String { rawValue }
}
