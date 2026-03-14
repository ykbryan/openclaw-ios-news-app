import SwiftUI

struct CategoriesView: View {
    private let categories = ["Technology", "Business", "World", "AI", "Startups"]

    var body: some View {
        NavigationStack {
            List(categories, id: \.self) { category in
                Label(category, systemImage: "tag")
            }
            .navigationTitle("Categories")
        }
    }
}

#Preview {
    CategoriesView()
}
