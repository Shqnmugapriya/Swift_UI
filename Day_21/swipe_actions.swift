import SwiftUI
import Foundation

struct SwipeItem: Identifiable {
    let id = UUID()
    let title: String
    var isFavorite = false
}

struct SwipeActionsExampleView: View {
    @State private var items = [
        SwipeItem(title: "Swift"),
        SwipeItem(title: "Java"),
        SwipeItem(title: "Python")
    ]

    var body: some View {
        List {
            ForEach($items) { $item in
                HStack {
                    Text(item.title)

                    Spacer()

                    if item.isFavorite {
                        Image(systemName: "star.fill")
                            .foregroundStyle(.yellow)
                    }
                }
                .swipeActions(
                    edge: .leading,
                    allowsFullSwipe: false
                ) {
                    Button {
                        item.isFavorite.toggle()
                    } label: {
                        Label("Favorite",
                              systemImage: "star")
                    }
                    .tint(.orange)
                }
                .swipeActions(edge: .trailing) {
                    Button(role: .destructive) {
                        let id = item.id
                        items.removeAll { $0.id == id }
                    } label: {
                        Label("Delete",
                              systemImage: "trash")
                    }
                }
            }
        }
    }
}

#Preview {
    SwipeActionsExampleView()
}