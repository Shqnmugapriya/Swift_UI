import SwiftUI

struct PhotoGalleryPracticeView: View {

    let columns = [
        GridItem(.adaptive(minimum: 100), spacing: 10)
    ]

    let symbols = [
        "mountain.2.fill", "sun.max.fill",
        "moon.stars.fill", "cloud.fill",
        "leaf.fill", "water.waves",
        "snowflake", "flower.fill", "rainbow"
    ]

    let colors: [Color] = [
        .blue, .orange, .indigo,
        .gray, .green, .teal,
        .cyan, .pink, .purple
    ]

    var body: some View {
        NavigationStack {
            ScrollView {

                LazyVGrid(columns: columns, spacing: 10) {

                    ForEach(symbols.indices, id: \.self) { index in

                        RoundedRectangle(cornerRadius: 12)
                            .fill(colors[index].opacity(0.18))
                            .aspectRatio(1, contentMode: .fit)
                            .overlay {
                                Image(systemName: symbols[index])
                                    .font(.system(size: 36))
                                    .foregroundStyle(colors[index])
                            }
                    }
                }
                .padding()
            }
            .navigationTitle("Gallery")
        }
    }
}

#Preview {
    PhotoGalleryPracticeView()
}