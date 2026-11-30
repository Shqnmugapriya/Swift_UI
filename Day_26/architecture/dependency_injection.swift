import SwiftUI
import Observation

protocol Day26GreetingService {
    func greeting() -> String
}

struct Day26DefaultGreeting: Day26GreetingService {
    func greeting() -> String {
        "Hello from service"
    }
}

struct Day26MockGreeting: Day26GreetingService {
    func greeting() -> String {
        "Hello from mock"
    }
}

@Observable
final class Day26GreetingViewModel {
    private let service: any Day26GreetingService

    var message = ""

    init(service: any Day26GreetingService) {
        self.service = service
    }

    func load() {
        message = service.greeting()
    }
}

struct Day26DIView: View {
    @State private var vm =
        Day26GreetingViewModel(
            service: Day26MockGreeting()
        )

    var body: some View {
        VStack(spacing: 20) {
            Text(vm.message)

            Button("Load greeting", action: vm.load)
        }
    }
}

#Preview {
    Day26DIView()
}