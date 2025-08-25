import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 20) {
            Text("Task Manager").font(.largeTitle).bold()
            TaskListView()
            AddTaskView()
            RemoveTaskView()
        }
        .padding()
    }
}


#Preview {
    ContentView()
}
