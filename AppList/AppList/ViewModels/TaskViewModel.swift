import Foundation
import FirebaseFirestore
import SwiftUI
import Combine

final class TaskViewModel: ObservableObject {

    @Published var tasks: [TaskItem] = []
    @Published var sortOption: TaskSortOption = .az

    private let service = FirebaseService()
    private var listener: ListenerRegistration?

    var sortedTasks: [TaskItem] {
        switch sortOption {
        case .az:
            return tasks.sorted {
                $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
            }
        case .za:
            return tasks.sorted {
                $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedDescending
            }
        case .categoryAZ:
            return tasks.sorted {
                let categoryCompare = $0.category.rawValue.localizedCaseInsensitiveCompare($1.category.rawValue)
                if categoryCompare == .orderedSame {
                    return $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
                }
                return categoryCompare == .orderedAscending
            }
        case .categoryZA:
            return tasks.sorted {
                let categoryCompare = $0.category.rawValue.localizedCaseInsensitiveCompare($1.category.rawValue)
                if categoryCompare == .orderedSame {
                    return $0.title.localizedCaseInsensitiveCompare($1.title) == .orderedAscending
                }
                return categoryCompare == .orderedDescending
            }
        }
    }

    deinit {
        listener?.remove()
    }

    func startListening() {
        listener?.remove()

        listener = service.listenTasks { [weak self] tasks in
            DispatchQueue.main.async {
                withAnimation(.easeInOut) {
                    self?.tasks = tasks
                }
            }
        }
    }

    func addTask(title: String, description: String, category: TaskCategory) {
        let cleanTitle = title.trimmingCharacters(in: .whitespacesAndNewlines)
        let cleanDescription = description.trimmingCharacters(in: .whitespacesAndNewlines)

        guard !cleanTitle.isEmpty else { return }

        service.addTask(
            title: cleanTitle,
            description: cleanDescription,
            category: category
        )
    }

    func toggle(task: TaskItem) {
        withAnimation(.spring()) {
            service.toggleTask(id: task.id, isDone: !task.isDone)
        }
    }

    func delete(task: TaskItem) {
        withAnimation(.spring()) {
            service.deleteTask(id: task.id)
        }
    }

    func delete(at offsets: IndexSet) {
        offsets.forEach { index in
            let task = sortedTasks[index]
            delete(task: task)
        }
    }
}
