import SwiftUI

struct UserListView: View {
    @Environment(AppDependencies.self) private var deps
    @State private var viewModel: UserListViewModel?

    var body: some View {
        NavigationStack {
            Group {
                if let viewModel {
                    content(viewModel: viewModel)
                } else {
                    ProgressView()
                }
            }
            .navigationTitle("Usuarios")
            .task {
                if viewModel == nil {
                    let vm = UserListViewModel(service: deps.userService)
                    viewModel = vm
                    await vm.load()
                }
            }
        }
    }

    @ViewBuilder
    private func content(viewModel: UserListViewModel) -> some View {
        @Bindable var viewModel = viewModel
        switch viewModel.state {
        case .idle, .loading:
            ProgressView().controlSize(.large)
        case .empty:
            ContentUnavailableView("Sin resultados", systemImage: "tray", description: Text("No hay usuarios para mostrar."))
        case .failed(let message):
            ContentUnavailableView {
                Label("Error", systemImage: "exclamationmark.triangle")
            } description: {
                Text(message)
            } actions: {
                Button("Reintentar") { Task { await viewModel.load() } }
                    .buttonStyle(.borderedProminent)
            }
        case .loaded:
            List(viewModel.filteredUsers) { user in
                NavigationLink(value: user) {
                    UserRowView(user: user)
                }
            }
            .searchable(text: $viewModel.searchText, prompt: "Buscar por nombre")
            .refreshable { await viewModel.refresh() }
            .navigationDestination(for: User.self) { user in
                UserDetailView(user: user)
            }
        }
    }
}

#Preview {
    UserListView()
        .environment(AppDependencies.live())
}
