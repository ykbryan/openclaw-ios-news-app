import SwiftUI

struct TopStoriesView: View {
    var body: some View {
        NavigationStack {
            List {
                Section("Today") {
                    Label("OpenClaw launches app scaffold", systemImage: "sparkles")
                    Label("Three-tab architecture is ready", systemImage: "hammer")
                    Label("Next step: wire up real news data", systemImage: "antenna.radiowaves.left.and.right")
                }
            }
            .navigationTitle("Top Stories")
        }
    }
}

#Preview {
    TopStoriesView()
}
