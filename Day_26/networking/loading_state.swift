enum Day26LoadState {
    case loading
    case success(String)
    case failure(String)
}

switch state {

case .loading:
    ProgressView("Loading...")

case .success(let text):
    Text(text)

case .failure(let message):
    Text(message)

    Button("Retry") {
        attempt += 1
    }
}