import Foundation

struct TaskItem: Identifiable, Equatable {
    let id: String
    let title: String
    let taskDescription: String
    var isDone: Bool
    let category: TaskCategory
    let createdAt: Date
}

enum TaskCategory: String, CaseIterable, Identifiable {
    case compras = "Compras"
    case academia = "Academia"
    case livros = "Livros"
    case casa = "Casa"
    case games = "Games"
    case viagens = "Viagens"
    case presentes = "Presentes"
    case musicas = "Músicas"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .compras: return "cart.fill"
        case .academia: return "figure.strengthtraining.traditional"
        case .livros: return "book.fill"
        case .casa: return "house.fill"
        case .games: return "gamecontroller.fill"
        case .viagens: return "airplane"
        case .presentes: return "gift.fill"
        case .musicas: return "music.note"
        }
    }

    static func from(_ value: String?) -> TaskCategory {
        guard let value else { return .casa }
        return TaskCategory(rawValue: value) ?? .casa
    }
}

enum TaskSortOption: String, CaseIterable, Identifiable {
    case az = "Título A-Z"
    case za = "Título Z-A"
    case categoryAZ = "Categoria A-Z"
    case categoryZA = "Categoria Z-A"

    var id: String { rawValue }
}
