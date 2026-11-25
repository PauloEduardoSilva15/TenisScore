import SwiftUI

@main struct MyApp: App {
    /// Stores the application's navigation router.
    ///
    /// The router is declared as `@State` so SwiftUI can react to
    /// whenever the navigation state changes.
    @State private var router = AppRouter()
    
    var body: some Scene {
        WindowGroup {
            /// Root navigation container for the application.
            ///
            /// Navigation is driven by `AppRouter` through its `NavigationPath`.
            NavigationStack(path: $router.path) {
                Group {
                    MatchTestView(match: Match(playersA: ["Ana"], playersB: ["Bia"]))
                }
                .navigationDestination(for: Route.self) { route in
                    RouterManager(route: route)
                }
            }
            .environment(router)
        }
    }
}
