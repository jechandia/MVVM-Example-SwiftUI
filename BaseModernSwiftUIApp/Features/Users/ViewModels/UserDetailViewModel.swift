import Foundation
import Observation

@Observable
@MainActor
final class UserDetailViewModel {
    private(set) var user: User
    private(set) var isLoading = false
    var errorMessage: String?

    private let service: UserServiceProtocol

    init(user: User, service: UserServiceProtocol) {
        self.user = user
        self.service = service
    }

    func reload() async {
        isLoading = true
        defer { isLoading = false }
        do {
            user = try await service.fetchUser(id: user.id)
        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
