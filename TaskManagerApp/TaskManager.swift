import Foundation

class TaskManager: ObservableObject {
    @Published var tasks: [String] = []
}
