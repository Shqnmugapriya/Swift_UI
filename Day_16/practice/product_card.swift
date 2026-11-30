import SwiftUI

struct ProductCardView: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 15) {

            ZStack(alignment: .topTrailing) {

                RoundedRectangle(cornerRadius: 12)
                    .fill(.blue.opacity(0.12))
                    .frame(height: 150)
                    .overlay {
                        Image(systemName: "headphones")
                            .font(.system(size: 70))
                            .foregroundStyle(.blue)
                    }

                Text("NEW")
                    .font(.caption)
                    .bold()
                    .padding(8)
                    .background(.orange)
                    .foregroundStyle(.white)
                    .clipShape(Capsule())
                    .padding(10)
            }

            Text("Wireless Headphones")
                .font(.title2)
                .bold()

            Text("Bluetooth audio")
                .foregroundStyle(.secondary)

            Divider()

            HStack {
                Text("₹1,499")
                    .font(.headline)

                Spacer()

                Button("Add to Cart") {
                    print("Product added to cart")
                }
                .buttonStyle(.borderedProminent)
            }
        }
        .padding(20)
        .frame(maxWidth: 350)
    }
}

#Preview {
    ProductCardView()
}