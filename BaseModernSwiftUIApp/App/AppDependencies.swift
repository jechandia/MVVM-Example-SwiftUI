import Foundation
import Observation

@Observable
final class AppDependencies {
    let apiClient: APIClient
    let userService: UserServiceProtocol
    let storage: KeyValueStorage

    init(
        apiClient: APIClient,
        userService: UserServiceProtocol,
        storage: KeyValueStorage
    ) {
        self.apiClient = apiClient
        self.userService = userService
        self.storage = storage
    }

    static func live() -> AppDependencies {
        let client = APIClient(baseURL: URL(string: "https://jsonplaceholder.typicode.com")!)
        return AppDependencies(
            apiClient: client,
            userService: UserService(client: client),
            storage: UserDefaultsStorage()
        )
    }
}
