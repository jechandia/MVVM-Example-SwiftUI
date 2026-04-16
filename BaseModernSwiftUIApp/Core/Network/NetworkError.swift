import Foundation

enum NetworkError: LocalizedError, Equatable {
    case invalidURL
    case invalidResponse
    case statusCode(Int)
    case decoding(String)
    case transport(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:            return "URL inválida."
        case .invalidResponse:       return "Respuesta inválida del servidor."
        case .statusCode(let code):  return "Error del servidor (\(code))."
        case .decoding(let msg):     return "No se pudo decodificar la respuesta: \(msg)"
        case .transport(let msg):    return "Fallo de red: \(msg)"
        }
    }
}
