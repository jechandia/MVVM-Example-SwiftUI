import Foundation
import Observation

enum AppTab: Hashable {
    case users
    case settings
}

@Observable
@MainActor
final class AppRouter {
    var selectedTab: AppTab = .users
    var usersPath: [User] = []

    func resetUsers() { usersPath.removeAll() }
}
