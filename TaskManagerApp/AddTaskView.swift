import SwiftUI

struct AddTaskView: View {
    @EnvironmentObject var taskManager: TaskManager
    @State private var newTask: String = ""

    var body: some View {
        HStack {
            TextField("Write new task", text: $newTask)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button(action: {
                if !newTask.isEmpty {
                    taskManager.tasks.append(newTask)
                    newTask = ""
                }
            }) {
                Text("Add")
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
    }
}

