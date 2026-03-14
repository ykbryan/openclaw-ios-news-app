import SwiftUI
import SwiftData

struct SavedView: View {
    @Query(
        filter: #Predicate<Article> { article in
            article.isSaved == true
        },
        sort: [SortDescriptor(\Article.savedAt, order: .reverse)]
    ) private var savedArticles: [Article]

    var body: some View {
        NavigationStack {
            Group {
                if savedArticles.isEmpty {
                    ContentUnavailableView("No Saved Articles", systemImage: "bookmark.slash", description: Text("Save an article from Top Stories to keep it here."))
                } else {
                    List(savedArticles) { article in
                        NavigationLink {
                            ArticleDetailView(article: article)
                        } label: {
                            ArticleRowView(article: article)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Saved")
        }
    }
}

#Preview {
    SavedView()
        .modelContainer(for: Article.self, inMemory: true)
}
