import Foundation
import Observation

@Observable
@MainActor
final class UserListViewModel {
    enum State: Equatable {
        case idle
        case loading
        case loaded([User])
        case empty
        case failed(String)
    }

    private(set) var state: State = .idle
    var searchText: String = ""

    private let service: UserServiceProtocol

    init(service: UserServiceProtocol) {
        self.service = service
    }

    var filteredUsers: [User] {
        guard case .loaded(let users) = state else { return [] }
        guard !searchText.isEmpty else { return users }
        return users.filter {
            $0.name.localizedCaseInsensitiveContains(searchText) ||
            $0.username.localizedCaseInsensitiveContains(searchText)
        }
    }

    func load() async {
        state = .loading
        do {
            let users = try await service.fetchUsers()
            state = users.isEmpty ? .empty : .loaded(users)
        } catch {
            state = .failed(error.localizedDescription)
        }
    }

    func refresh() async { await load() }
}
