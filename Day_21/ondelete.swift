import SwiftUI

struct OnDeleteExampleView: View {
    @State private var fruits = [
        "Apple", "Mango", "Orange"
    ]

    var body: some View {
        NavigationStack {
            List {
                ForEach(fruits, id: \.self) { fruit in
                    Text(fruit)
                }
                .onDelete { offsets in
                    fruits.remove(atOffsets: offsets)
                }
            }
            .navigationTitle("Fruits")
            .toolbar {
                EditButton()
            }
        }
    }
}

#Preview {
    OnDeleteExampleView()
}