import SwiftUI

struct SavedView: View {
    var body: some View {
        NavigationStack {
            ContentUnavailableView(
                "No Saved Articles",
                systemImage: "bookmark.slash",
                description: Text("Articles you save for later will appear here.")
            )
            .navigationTitle("Saved")
        }
    }
}

#Preview {
    SavedView()
}
