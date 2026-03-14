import SwiftUI
import SwiftData

@Model
final class Article {
    @Attribute(.unique) var id: String
    var title: String
    var summary: String
    var author: String
    var source: String
    var category: String
    var urlString: String
    var imageSystemName: String
    var publishedAt: Date
    var isSaved: Bool
    var savedAt: Date?

    init(
        id: String,
        title: String,
        summary: String,
        author: String,
        source: String,
        category: String,
        urlString: String,
        imageSystemName: String,
        publishedAt: Date,
        isSaved: Bool = false,
        savedAt: Date? = nil
    ) {
        self.id = id
        self.title = title
        self.summary = summary
        self.author = author
        self.source = source
        self.category = category
        self.urlString = urlString
        self.imageSystemName = imageSystemName
        self.publishedAt = publishedAt
        self.isSaved = isSaved
        self.savedAt = savedAt
    }

    convenience init(snapshot: ArticleSnapshot) {
        self.init(
            id: snapshot.id,
            title: snapshot.title,
            summary: snapshot.summary,
            author: snapshot.author,
            source: snapshot.source,
            category: snapshot.category,
            urlString: snapshot.urlString,
            imageSystemName: snapshot.imageSystemName,
            publishedAt: snapshot.publishedAt
        )
    }
}

struct ArticleSnapshot: Identifiable, Hashable {
    let id: String
    let title: String
    let summary: String
    let author: String
    let source: String
    let category: String
    let urlString: String
    let imageSystemName: String
    let publishedAt: Date
}

enum MockNewsService {
    static let topStories: [ArticleSnapshot] = [
        ArticleSnapshot(id: "ai-1", title: "Open-source AI agents reshape enterprise workflows", summary: "Teams are increasingly deploying task-specific AI agents to automate research, reporting, and operational handoffs across departments.", author: "Nina Patel", source: "OpenClaw Daily", category: "AI", urlString: "https://example.com/open-source-ai-agents", imageSystemName: "brain.head.profile", publishedAt: .now.addingTimeInterval(-60 * 45)),
        ArticleSnapshot(id: "tech-1", title: "Apple expands on-device intelligence for mobile apps", summary: "Developers are rethinking app architecture as more inference workloads move directly onto user devices for speed and privacy.", author: "Marcus Lim", source: "Signal Weekly", category: "Technology", urlString: "https://example.com/apple-on-device-intelligence", imageSystemName: "iphone.gen3", publishedAt: .now.addingTimeInterval(-60 * 90)),
        ArticleSnapshot(id: "biz-1", title: "SEA startups focus on profitability over vanity growth", summary: "Founders across Southeast Asia are prioritizing resilient margins, tighter GTM discipline, and clear paths to sustainable expansion.", author: "Rachel Tan", source: "Operator Brief", category: "Business", urlString: "https://example.com/sea-startup-profitability", imageSystemName: "chart.line.uptrend.xyaxis", publishedAt: .now.addingTimeInterval(-60 * 180)),
        ArticleSnapshot(id: "world-1", title: "Regulators weigh new frameworks for cross-border AI governance", summary: "Policymakers are exploring interoperable standards that can balance innovation, transparency, and regional compliance needs.", author: "Alicia Wong", source: "Global Ledger", category: "World", urlString: "https://example.com/ai-governance-frameworks", imageSystemName: "globe.asia.australia", publishedAt: .now.addingTimeInterval(-60 * 320)),
        ArticleSnapshot(id: "startup-1", title: "Founders adopt AI-native product discovery loops", summary: "Early-stage teams are using AI copilots to compress customer research, prototype testing, and prioritization into faster weekly cycles.", author: "Joel Teo", source: "Launch Notes", category: "Startups", urlString: "https://example.com/ai-product-discovery-loops", imageSystemName: "sparkles.rectangle.stack", publishedAt: .now.addingTimeInterval(-60 * 420))
    ]
}

struct TopStoriesView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor(\Article.publishedAt, order: .reverse)]) private var storedArticles: [Article]

    var body: some View {
        NavigationStack {
            Group {
                if storedArticles.isEmpty {
                    ContentUnavailableView("No Stories Yet", systemImage: "newspaper", description: Text("Tap Load Mock Feed to populate the MVP news feed."))
                } else {
                    List(storedArticles) { article in
                        NavigationLink {
                            ArticleDetailView(article: article)
                        } label: {
                            ArticleRowView(article: article)
                        }
                    }
                    .listStyle(.plain)
                }
            }
            .navigationTitle("Top Stories")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(storedArticles.isEmpty ? "Load Mock Feed" : "Refresh Feed") {
                        loadMockFeed()
                    }
                }
            }
        }
        .task {
            if storedArticles.isEmpty {
                loadMockFeed()
            }
        }
    }

    private func loadMockFeed() {
        for snapshot in MockNewsService.topStories {
            if let existing = storedArticles.first(where: { $0.id == snapshot.id }) {
                existing.title = snapshot.title
                existing.summary = snapshot.summary
                existing.author = snapshot.author
                existing.source = snapshot.source
                existing.category = snapshot.category
                existing.urlString = snapshot.urlString
                existing.imageSystemName = snapshot.imageSystemName
                existing.publishedAt = snapshot.publishedAt
            } else {
                modelContext.insert(Article(snapshot: snapshot))
            }
        }

        try? modelContext.save()
    }
}

struct ArticleRowView: View {
    let article: Article

    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            Image(systemName: article.imageSystemName)
                .font(.title2)
                .foregroundStyle(.accent)
                .frame(width: 44, height: 44)
                .background(Color.accentColor.opacity(0.12))
                .clipShape(RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 6) {
                HStack {
                    Text(article.category.uppercased())
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)

                    Spacer()

                    if article.isSaved {
                        Image(systemName: "bookmark.fill")
                            .foregroundStyle(.blue)
                    }
                }

                Text(article.title)
                    .font(.headline)
                    .foregroundStyle(.primary)
                    .multilineTextAlignment(.leading)

                Text(article.summary)
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .lineLimit(2)

                Text("\(article.source) • \(article.author)")
                    .font(.caption)
                    .foregroundStyle(.tertiary)
            }
        }
        .padding(.vertical, 4)
    }
}

struct ArticleDetailView: View {
    @Environment(\.modelContext) private var modelContext
    let article: Article

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                VStack(alignment: .leading, spacing: 12) {
                    Image(systemName: article.imageSystemName)
                        .font(.system(size: 44))
                        .foregroundStyle(.accent)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 28)
                        .background(Color.accentColor.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))

                    Text(article.category.uppercased())
                        .font(.caption.weight(.bold))
                        .foregroundStyle(.secondary)

                    Text(article.title)
                        .font(.largeTitle.bold())

                    Text(article.summary)
                        .font(.title3)
                        .foregroundStyle(.secondary)
                }

                VStack(alignment: .leading, spacing: 8) {
                    Label(article.author, systemImage: "person")
                    Label(article.source, systemImage: "building.2")
                    Label(article.publishedAt.formatted(date: .abbreviated, time: .shortened), systemImage: "clock")
                    Label(article.urlString, systemImage: "link")
                        .textSelection(.enabled)
                }
                .font(.subheadline)
                .foregroundStyle(.secondary)

                Button {
                    toggleSave()
                } label: {
                    Label(article.isSaved ? "Remove from Saved" : "Save Article", systemImage: article.isSaved ? "bookmark.slash" : "bookmark")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
            }
            .padding()
        }
        .navigationTitle("Article")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func toggleSave() {
        article.isSaved.toggle()
        article.savedAt = article.isSaved ? .now : nil
        try? modelContext.save()
    }
}

#Preview {
    TopStoriesView()
        .modelContainer(for: Article.self, inMemory: true)
}
