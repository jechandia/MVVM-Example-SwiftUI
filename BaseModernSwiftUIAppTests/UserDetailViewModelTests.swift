import Testing
@testable import BaseModernSwiftUIApp

@MainActor
struct UserDetailViewModelTests {

    @Test
    func reload_updatesUserOnSuccess() async {
        let service = MockUserService()
        let updated = User(id: 1, name: "Ada L.", username: "ada",
                           email: "new@example.com", phone: nil, website: nil, company: nil)
        service.userResult = .success(updated)
        let sut = UserDetailViewModel(user: .preview, service: service)

        await sut.reload()

        #expect(sut.user == updated)
        #expect(sut.errorMessage == nil)
        #expect(sut.isLoading == false)
    }

    @Test
    func reload_setsErrorOnFailure() async {
        let service = MockUserService()
        service.userResult = .failure(NetworkError.statusCode(500))
        let sut = UserDetailViewModel(user: .preview, service: service)

        await sut.reload()

        #expect(sut.errorMessage != nil)
    }
}
