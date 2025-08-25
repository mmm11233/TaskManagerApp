import SwiftUI

struct TaskListView: View {
    @EnvironmentObject var taskManager: TaskManager

    var body: some View {
        VStack(alignment: .leading) {
            Text("Tasks:")
                .font(.headline)

            if taskManager.tasks.isEmpty {
                Text("There are no tasks")
                    .foregroundColor(.gray)
            } else {
                List {
                    ForEach(taskManager.tasks.indices, id: \.self) { index in
                        Text("\(index). \(taskManager.tasks[index])")
                    }
                }
                .frame(height: 200)
            }
        }
    }
}

