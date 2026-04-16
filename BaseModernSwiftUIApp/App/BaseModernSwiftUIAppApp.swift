import SwiftUI

@main
struct BaseModernSwiftUIAppApp: App {
    @State private var dependencies = AppDependencies.live()

    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environment(dependencies)
        }
    }
}
