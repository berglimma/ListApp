import SwiftUI

struct TaskListView: View {

    @StateObject private var vm = TaskViewModel()
    @State private var newTask = ""
    @State private var taskDescription = ""
    @State private var selectedCategory: TaskCategory = .compras

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 18) {
                    header
                    inputCard
                    categoryGrid
                    sortPicker
                    taskList
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground).ignoresSafeArea())
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                vm.startListening()
            }
        }
    }

    private var header: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("Minhas Tarefas")
                    .font(.largeTitle)
                    .bold()

                Text("Adicione, apague e ordene por título ou categoria")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            NavigationLink {
                DashboardView(tasks: vm.tasks)
            } label: {
                Image(systemName: "chart.bar.fill")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.accentColor)
                    .cornerRadius(16)
            }
        }
    }

    private var inputCard: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Nova tarefa")
                .font(.headline)

            TextField("Título da tarefa", text: $newTask)
                .padding()
                .background(Color(.tertiarySystemGroupedBackground))
                .cornerRadius(14)

            TextField("Descrição opcional", text: $taskDescription, axis: .vertical)
                .lineLimit(2...4)
                .padding()
                .background(Color(.tertiarySystemGroupedBackground))
                .cornerRadius(14)

            HStack {
                Label(selectedCategory.rawValue, systemImage: selectedCategory.icon)
                    .font(.subheadline)
                    .foregroundColor(.secondary)

                Spacer()

                Button {
                    withAnimation(.spring()) {
                        vm.addTask(
                            title: newTask,
                            description: taskDescription,
                            category: selectedCategory
                        )
                        newTask = ""
                        taskDescription = ""
                    }
                } label: {
                    Label("Adicionar", systemImage: "plus.circle.fill")
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.accentColor)
                        .cornerRadius(14)
                }
                .disabled(newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                .opacity(newTask.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? 0.5 : 1)
            }
        }
        .padding()
        .background(Color(.secondarySystemGroupedBackground))
        .cornerRadius(22)
    }

    private var categoryGrid: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Categorias")
                .font(.headline)

            LazyVGrid(columns: columns, spacing: 12) {
                ForEach(TaskCategory.allCases) { category in
                    Button {
                        withAnimation(.spring()) {
                            selectedCategory = category
                        }
                    } label: {
                        HStack(spacing: 12) {
                            Image(systemName: category.icon)
                                .font(.title3)
                                .foregroundColor(selectedCategory == category ? .white : .accentColor)
                                .frame(width: 32, height: 32)

                            Text(category.rawValue)
                                .font(.subheadline)
                                .fontWeight(.semibold)
                                .foregroundColor(selectedCategory == category ? .white : .primary)

                            Spacer()
                        }
                        .padding()
                        .background(selectedCategory == category ? Color.accentColor : Color(.secondarySystemGroupedBackground))
                        .cornerRadius(18)
                    }
                    .buttonStyle(.plain)
                }
            }
        }
    }

    private var sortPicker: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Ordenar por")
                .font(.headline)

            Picker("Ordenação", selection: $vm.sortOption) {
                ForEach(TaskSortOption.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.menu)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(Color(.secondarySystemGroupedBackground))
            .cornerRadius(16)
        }
    }

    private var taskList: some View {
        VStack(spacing: 8) {
            if vm.sortedTasks.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "checklist")
                        .font(.system(size: 54))
                        .foregroundColor(.secondary)

                    Text("Nenhuma tarefa cadastrada")
                        .font(.headline)
                        .foregroundColor(.secondary)
                }
                .frame(maxWidth: .infinity)
                .padding(.vertical, 40)
            } else {
                ForEach(Array(vm.sortedTasks.enumerated()), id: \.element.id) { index, task in
                    TaskRowView(
                        number: index + 1,
                        task: task,
                        onToggle: {
                            vm.toggle(task: task)
                        },
                        onDelete: {
                            vm.delete(task: task)
                        }
                    )
                }
            }
        }
    }
}
