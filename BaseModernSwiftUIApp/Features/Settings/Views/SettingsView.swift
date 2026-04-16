import SwiftUI

struct SettingsView: View {
    @Environment(AppDependencies.self) private var deps
    @State private var viewModel: SettingsViewModel?

    var body: some View {
        NavigationStack {
            Group {
                if let viewModel {
                    form(viewModel: viewModel)
                } else {
                    ProgressView()
                }
            }
            .navigationTitle("Ajustes")
            .task {
                if viewModel == nil {
                    viewModel = SettingsViewModel(storage: deps.storage)
                }
            }
        }
    }

    private func form(viewModel: SettingsViewModel) -> some View {
        @Bindable var viewModel = viewModel
        return Form {
            Section("Perfil") {
                TextField("Nombre de usuario", text: $viewModel.username)
                    .textInputAutocapitalization(.never)
            }
            Section("Apariencia") {
                Toggle("Modo oscuro", isOn: $viewModel.prefersDarkMode)
            }
            Section("Información") {
                LabeledContent("Versión", value: viewModel.appVersion)
            }
        }
        .preferredColorScheme(viewModel.prefersDarkMode ? .dark : nil)
    }
}

#Preview {
    SettingsView().environment(AppDependencies.live())
}
