import SwiftUI
import SwiftData

struct CategoriesView: View {
    @Query(sort: [SortDescriptor(\Article.category), SortDescriptor(\Article.publishedAt, order: .reverse)]) private var articles: [Article]

    private var groupedArticles: [(key: String, value: [Article])] {
        Dictionary(grouping: articles, by: { $0.category })
            .sorted { $0.key < $1.key }
    }

    var body: some View {
        NavigationStack {
            Group {
                if groupedArticles.isEmpty {
                    ContentUnavailableView("No Categories Yet", systemImage: "square.grid.2x2", description: Text("Load the mock feed from Top Stories to browse categories."))
                } else {
                    List {
                        ForEach(groupedArticles, id: \.key) { category, items in
                            Section(category) {
                                ForEach(items) { article in
                                    NavigationLink {
                                        ArticleDetailView(article: article)
                                    } label: {
                                        ArticleRowView(article: article)
                                    }
                                }
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    CategoriesView()
        .modelContainer(for: Article.self, inMemory: true)
}
