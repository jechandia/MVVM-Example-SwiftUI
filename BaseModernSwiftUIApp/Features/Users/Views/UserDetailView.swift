import SwiftUI

struct UserDetailView: View {
    @Environment(AppDependencies.self) private var deps
    @State private var viewModel: UserDetailViewModel?
    private let initialUser: User

    init(user: User) { self.initialUser = user }

    var body: some View {
        Group {
            if let viewModel {
                detail(for: viewModel)
            } else {
                ProgressView()
            }
        }
        .navigationTitle(initialUser.name)
        .navigationBarTitleDisplayMode(.inline)
        .task {
            if viewModel == nil {
                viewModel = UserDetailViewModel(user: initialUser, service: deps.userService)
            }
        }
    }

    @ViewBuilder
    private func detail(for viewModel: UserDetailViewModel) -> some View {
        @Bindable var viewModel = viewModel
        Form {
            Section("Contacto") {
                LabeledContent("Email", value: viewModel.user.email)
                if let phone = viewModel.user.phone {
                    LabeledContent("Teléfono", value: phone)
                }
                if let website = viewModel.user.website {
                    LabeledContent("Sitio web", value: website)
                }
            }
            if let company = viewModel.user.company {
                Section("Empresa") {
                    LabeledContent("Nombre", value: company.name)
                    if let slogan = company.catchPhrase {
                        LabeledContent("Lema", value: slogan)
                    }
                }
            }
        }
        .loadingOverlay(viewModel.isLoading)
        .errorAlert($viewModel.errorMessage)
        .refreshable { await viewModel.reload() }
    }
}

#Preview {
    NavigationStack {
        UserDetailView(user: .preview)
    }
    .environment(AppDependencies.live())
}
