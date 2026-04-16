import Testing
@testable import BaseModernSwiftUIApp

@MainActor
struct UserListViewModelTests {

    @Test
    func loadSuccess_populatesLoadedState() async {
        let service = MockUserService()
        service.usersResult = .success([.preview])
        let sut = UserListViewModel(service: service)

        await sut.load()

        #expect(sut.state == .loaded([.preview]))
        #expect(service.fetchUsersCallCount == 1)
    }

    @Test
    func loadEmpty_setsEmptyState() async {
        let service = MockUserService()
        service.usersResult = .success([])
        let sut = UserListViewModel(service: service)

        await sut.load()

        #expect(sut.state == .empty)
    }

    @Test
    func loadFailure_setsFailedState() async {
        let service = MockUserService()
        service.usersResult = .failure(NetworkError.invalidResponse)
        let sut = UserListViewModel(service: service)

        await sut.load()

        if case .failed = sut.state {
            #expect(Bool(true))
        } else {
            Issue.record("Expected .failed state, got \(sut.state)")
        }
    }

    @Test
    func filter_returnsUsersMatchingSearch() async {
        let service = MockUserService()
        let ada = User.preview
        let alan = User(id: 2, name: "Alan Turing", username: "alan",
                        email: "alan@example.com", phone: nil, website: nil, company: nil)
        service.usersResult = .success([ada, alan])
        let sut = UserListViewModel(service: service)
        await sut.load()

        sut.searchText = "ala"

        #expect(sut.filteredUsers == [alan])
    }
}
