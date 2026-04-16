import Foundation
@testable import BaseModernSwiftUIApp

final class MockUserService: UserServiceProtocol, @unchecked Sendable {
    var usersResult: Result<[User], Error> = .success([])
    var userResult: Result<User, Error> = .success(.preview)

    private(set) var fetchUsersCallCount = 0
    private(set) var fetchUserCallCount = 0

    func fetchUsers() async throws -> [User] {
        fetchUsersCallCount += 1
        return try usersResult.get()
    }

    func fetchUser(id: Int) async throws -> User {
        fetchUserCallCount += 1
        return try userResult.get()
    }
}
