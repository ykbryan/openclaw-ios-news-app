import SwiftUI

struct CategoriesView: View {
    private let categories = ["Technology", "Business", "World", "AI", "Startups"]

    var body: some View {
        NavigationStack {
            List(categories, id: \.self) { category in
                VStack(alignment: .leading, spacing: 6) {
                    Label(category, systemImage: "tag")
                        .font(.headline)
                    Text("Ready for a filtered feed once the live API layer is connected.")
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.vertical, 4)
            }
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    CategoriesView()
}
