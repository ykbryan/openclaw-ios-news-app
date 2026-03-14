import SwiftUI

struct RootTabView: View {
    var body: some View {
        TabView {
            TopStoriesView()
                .tabItem {
                    Label("Top Stories", systemImage: "newspaper")
                }

            CategoriesView()
                .tabItem {
                    Label("Categories", systemImage: "square.grid.2x2")
                }

            SavedView()
                .tabItem {
                    Label("Saved", systemImage: "bookmark")
                }
        }
    }
}

#Preview {
    RootTabView()
}
