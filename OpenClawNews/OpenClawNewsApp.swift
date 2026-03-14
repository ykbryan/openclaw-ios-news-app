import SwiftUI
import SwiftData

@main
struct OpenClawNewsApp: App {
    var body: some Scene {
        WindowGroup {
            RootTabView()
        }
        .modelContainer(for: Article.self)
    }
}
