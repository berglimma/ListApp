import SwiftUI

struct AddTaskView: View {

    @Environment(\.dismiss) private var dismiss
    @State private var title: String = ""
    @State private var description: String = ""
    @State private var category: TaskCategory = .compras

    var onSave: (String, String, TaskCategory) -> Void

    var body: some View {
        NavigationStack {
            Form {
                Section("Tarefa") {
                    TextField("Título", text: $title)
                    TextField("Descrição opcional", text: $description, axis: .vertical)
                        .lineLimit(2...4)
                }

                Section("Categoria") {
                    Picker("Categoria", selection: $category) {
                        ForEach(TaskCategory.allCases) { item in
                            Label(item.rawValue, systemImage: item.icon).tag(item)
                        }
                    }
                }
            }
            .navigationTitle("Novo Item")
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        onSave(title, description, category)
                        dismiss()
                    }
                    .disabled(title.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                }
            }
            .scrollContentBackground(.hidden)
            .background(Color(.systemGroupedBackground))
        }
    }
}
