# OpenClawNews

SwiftUI MVP scaffold for an iOS news app with:

- A shared `Article` data model
- A mocked Top Stories feed via a service abstraction
- A reusable Article Detail screen
- SwiftData-backed local persistence for the Saved tab
- A starter Categories tab

## Current MVP flow

1. Browse mocked stories in **Top Stories**
2. Save any story from the row swipe action or detail screen
3. Re-open it later from the **Saved** tab with SwiftData persistence

## Next steps

- Replace `MockTopStoriesService` with a real API client
- Add category-specific feeds
- Support remote images and article source branding
- Add search and offline refresh behavior

Open `OpenClawNews.xcodeproj` in Xcode to continue.
