import Foundation

struct User: Identifiable, Codable, Hashable, Sendable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String?
    let website: String?
    let company: Company?

    struct Company: Codable, Hashable, Sendable {
        let name: String
        let catchPhrase: String?
    }
}

extension User {
    static let preview = User(
        id: 1,
        name: "Ada Lovelace",
        username: "ada",
        email: "ada@example.com",
        phone: "+1 555 0100",
        website: "ada.dev",
        company: .init(name: "Analytical Engine Co.", catchPhrase: "Computing the future")
    )
}
