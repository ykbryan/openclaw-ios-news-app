# OpenClawNews

A pure-native iOS news reader built with **SwiftUI** and **SwiftData**.

OpenClawNews is a lightweight MVP that demonstrates how to build a clean, fully native Apple-platform experience without third-party UI frameworks, external persistence layers, or backend dependencies. The app ships with a mocked local news feed, persists article state on-device with SwiftData, and presents content through a simple 3-tab navigation flow:

- **Top Stories**
- **Categories**
- **Saved**

## Why this app exists

This project is intentionally small and opinionated:

- **Pure native stack** — built with SwiftUI, SwiftData, and Apple system components only
- **Simple architecture** — easy to understand, extend, and demo
- **Local-first MVP** — article state is persisted on-device, including saved articles
- **Clear product flow** — one feed, one categorization view, one saved-reading list

It is a good starting point for:

- SwiftUI learning and prototyping
- local-first iOS app patterns
- small content apps with a clean tab-based UX
- replacing mock data with a real API later

## Tech stack

- **Language:** Swift 5
- **UI:** SwiftUI
- **Persistence:** SwiftData
- **Minimum deployment target:** iOS 17.0
- **Project type:** Xcode native iOS app (`.xcodeproj`)

## Architecture overview

OpenClawNews follows a deliberately straightforward native architecture.

### 1. App entry point

`OpenClawNewsApp.swift` is the app entry point.

- launches the root tab interface via `RootTabView()`
- attaches a SwiftData model container with:

```swift
.modelContainer(for: Article.self)
```

This makes the `Article` model available across the app through SwiftUI environment integration.

### 2. Root navigation

`RootTabView.swift` defines the main user experience:

- **Top Stories** tab
- **Categories** tab
- **Saved** tab

The app uses a standard `TabView`, which keeps the navigation model familiar, native, and easy to scale.

### 3. Feature views

The main feature views are intentionally separated by user task:

- `TopStoriesView.swift`
- `CategoriesView.swift`
- `SavedView.swift`

This keeps responsibilities clear:

- **Top Stories** owns feed loading and article discovery
- **Categories** owns grouped browsing
- **Saved** owns the saved article list

### 4. Shared article UI

`TopStoriesView.swift` also contains reusable building blocks used by the rest of the app:

- `ArticleRowView`
- `ArticleDetailView`
- `Article`
- `ArticleSnapshot`
- `MockNewsService`

That keeps the MVP compact while still separating the app into understandable layers:

- **data model** (`Article`, `ArticleSnapshot`)
- **mock content source** (`MockNewsService`)
- **list UI** (`ArticleRowView`)
- **detail UI + save action** (`ArticleDetailView`)

## Data model and persistence

The app uses **SwiftData** for local persistence.

### `Article` model

The core model is declared with `@Model`:

```swift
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
}
```

### Why SwiftData fits this app

SwiftData gives the project a very clean local-first implementation:

- **articles persist across launches**
- **saved state is durable on-device**
- **views stay reactive via `@Query`**
- **no repository boilerplate is required for this MVP**

### How data flows

The current feed is backed by `MockNewsService.topStories`, which returns an array of `ArticleSnapshot` items.

When the feed loads:

1. the app checks whether each snapshot already exists in SwiftData
2. existing rows are updated in place
3. missing rows are inserted into the model context
4. the context is saved

This gives the app a simple but effective content-refresh pattern while preserving user state like bookmarks.

## UI flow

The user experience is centered around three tabs.

### 1. Top Stories

**Purpose:** the main feed and default entry point.

Behavior:

- automatically loads the mock feed on first launch
- shows a list of persisted `Article` objects sorted by `publishedAt` descending
- provides a toolbar action:
  - `Load Mock Feed` when empty
  - `Refresh Feed` after content exists
- lets the user tap into article detail

If the store is empty, the view shows a native `ContentUnavailableView` instead of a blank screen.

### 2. Categories

**Purpose:** browse the same persisted content by topic.

Behavior:

- fetches all stored articles via SwiftData
- groups them by `category`
- sorts category sections alphabetically
- sorts articles inside each category by newest first
- reuses the same row and detail UI as the main feed

This gives the app a second discovery path without duplicating data.

### 3. Saved

**Purpose:** quick access to bookmarked articles.

Behavior:

- uses a filtered SwiftData query where `isSaved == true`
- sorts by `savedAt` descending so the most recently saved items appear first
- reuses the same row and detail UI

This creates a local reading list with almost no extra state-management complexity.

## Article detail behavior

The detail screen presents:

- category label
- headline
- summary
- author
- source
- publish timestamp
- URL string
- save/remove action

Tapping the save button toggles:

- `article.isSaved`
- `article.savedAt`

Then the updated object is persisted through the SwiftData model context.

Because every tab reads from the same persisted model, changes are reflected naturally across the app.

## Project structure

```text
OpenClawNews/
├── OpenClawNews.xcodeproj
├── README.md
└── OpenClawNews/
    ├── Assets.xcassets
    ├── CategoriesView.swift
    ├── OpenClawNewsApp.swift
    ├── RootTabView.swift
    ├── SavedView.swift
    ├── TopStoriesView.swift
    └── Preview Content/
```

## Setup and run

### Requirements

- macOS with a recent version of Xcode
- **Xcode 16+** recommended
- iOS 17.0 simulator or device target
- Apple developer tooling configured locally

### Run in Xcode

1. Clone the repository:

   ```bash
   git clone https://github.com/ykbryan/openclaw-ios-news-app.git
   cd openclaw-ios-news-app
   ```

2. Open the project in Xcode:

   ```bash
   open OpenClawNews.xcodeproj
   ```

3. In Xcode, choose an iPhone simulator running iOS 17 or later.
4. Press **Run**.
5. On first launch, the app will automatically populate the local store with the mock feed.

### Build from the command line

You can also build with `xcodebuild`:

```bash
xcodebuild \
  -project OpenClawNews.xcodeproj \
  -scheme OpenClawNews \
  -destination 'platform=iOS Simulator,name=iPhone 16' \
  build
```

> Note: simulator names vary by local Xcode setup. Adjust the destination as needed.

## How the MVP behaves on first launch

- SwiftData initializes the local `Article` store
- `TopStoriesView` detects an empty store
- the mock feed is inserted into persistence
- the list renders from persisted records, not a transient in-memory array
- saving an article immediately makes it appear in the **Saved** tab
- the same article also reflects its saved state in **Top Stories** and **Categories**

## Design choices

### Pure-native SwiftUI

The UI is fully built with Apple-native components such as:

- `TabView`
- `NavigationStack`
- `List`
- `NavigationLink`
- `ContentUnavailableView`
- `ToolbarItem`

This keeps the app aligned with modern iOS design patterns and minimizes maintenance overhead.

### SwiftData over custom persistence layers

For this MVP, SwiftData is a good fit because it gives:

- local persistence with very little code
- reactive queries with `@Query`
- direct integration with SwiftUI environment and model context
- enough flexibility to grow into a richer offline-first app

### Mock service first

Using `MockNewsService` keeps the project deterministic and easy to run.

That means:

- no API keys
- no networking failures during setup
- no backend dependency for demos
- a clean path to swap in a real service later

## Extending the app

Easy next steps for this codebase include:

- replacing `MockNewsService` with a real network client
- moving models/services into dedicated files as the app grows
- adding article images from remote URLs
- introducing search and filtering
- supporting read/unread state
- adding share sheets and Safari in-app browsing
- caching remote content for offline reading
- writing unit tests around feed syncing and save behavior

## Notes

- This repository currently focuses on **MVP clarity** over layered abstraction.
- The codebase is intentionally compact so the architecture is easy to follow.
- The feed content is mocked, but the app state itself is genuinely persisted with SwiftData.

## License

Add your preferred license before public distribution if you want to explicitly permit reuse.
