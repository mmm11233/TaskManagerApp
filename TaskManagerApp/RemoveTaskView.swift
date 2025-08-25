import SwiftUI

struct RemoveTaskView: View {
    @EnvironmentObject var taskManager: TaskManager
    @State private var indexText: String = ""

    var body: some View {
        HStack {
            TextField("Write index to remove", text: $indexText)
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())

            Button(action: {
                if let index = Int(indexText),
                   index >= 0,
                   index < taskManager.tasks.count {
                    taskManager.tasks.remove(at: index)
                    indexText = ""
                }
            }) {
                Text("Remove")
                    .padding(.horizontal)
                    .padding(.vertical, 8)
                    .background(Color.red)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }
        }
    }
}
