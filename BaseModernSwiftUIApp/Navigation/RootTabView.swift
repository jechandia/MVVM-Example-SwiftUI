import SwiftUI

struct RootTabView: View {
    @State private var router = AppRouter()

    var body: some View {
        TabView(selection: $router.selectedTab) {
            UserListView()
                .tabItem { Label("Usuarios", systemImage: "person.2.fill") }
                .tag(AppTab.users)

            SettingsView()
                .tabItem { Label("Ajustes", systemImage: "gear") }
                .tag(AppTab.settings)
        }
        .environment(router)
    }
}

#Preview {
    RootTabView().environment(AppDependencies.live())
}
