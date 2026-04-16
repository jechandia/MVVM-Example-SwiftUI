import Foundation

protocol UserServiceProtocol: Sendable {
    func fetchUsers() async throws -> [User]
    func fetchUser(id: Int) async throws -> User
}

final class UserService: UserServiceProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol) {
        self.client = client
    }

    func fetchUsers() async throws -> [User] {
        try await client.request(Endpoint(path: "users"), as: [User].self)
    }

    func fetchUser(id: Int) async throws -> User {
        try await client.request(Endpoint(path: "users/\(id)"), as: User.self)
    }
}
