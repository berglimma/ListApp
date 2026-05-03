import Foundation
import FirebaseFirestore

final class FirebaseService {

    private let db = Firestore.firestore()
    private let collectionName = "tarefas"

    func listenTasks(completion: @escaping ([TaskItem]) -> Void) -> ListenerRegistration {
        db.collection(collectionName)
            .addSnapshotListener { snapshot, error in
                if let error = error {
                    print("Erro ao buscar tarefas: \(error.localizedDescription)")
                    completion([])
                    return
                }

                let tasks: [TaskItem] = snapshot?.documents.map { doc in
                    let data = doc.data()

                    return TaskItem(
                        id: doc.documentID,
                        title: data["title"] as? String ?? "",
                        taskDescription: data["description"] as? String ?? "",
                        isDone: data["isDone"] as? Bool ?? false,
                        category: TaskCategory.from(data["category"] as? String),
                        createdAt: (data["createdAt"] as? Timestamp)?.dateValue() ?? Date()
                    )
                } ?? []

                completion(tasks)
            }
    }

    func addTask(title: String, description: String, category: TaskCategory) {
        db.collection(collectionName).addDocument(data: [
            "title": title,
            "description": description,
            "category": category.rawValue,
            "isDone": false,
            "createdAt": Timestamp(date: Date())
        ])
    }

    func toggleTask(id: String, isDone: Bool) {
        db.collection(collectionName).document(id).updateData([
            "isDone": isDone
        ])
    }

    func deleteTask(id: String) {
        db.collection(collectionName).document(id).delete()
    }
}
