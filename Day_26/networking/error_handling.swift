import Foundation

enum Day26APIError: LocalizedError {
    case invalidResponse
    case httpStatus(Int)

    var errorDescription: String? {
        switch self {
        case .invalidResponse:
            return "Invalid server response"

        case .httpStatus(let code):
            return "HTTP error \(code)"
        }
    }
}