import SwiftUI
import FirebaseCore

@main
struct TaskAppApp: App {

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            TaskListView()
        }
    }
}
