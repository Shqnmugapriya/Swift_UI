import SwiftUI

struct GridExampleView: View {
    var body: some View {
        Grid(alignment: .leading, horizontalSpacing: 20,
             verticalSpacing: 15) {

            GridRow {
                Text("Subject").bold()
                Text("Marks").bold()
            }

            Divider()

            GridRow {
                Text("Swift")
                Text("95")
            }

            GridRow {
                Text("Java")
                Text("90")
            }

            GridRow {
                Text("Python")
                Text("85")
            }
        }
        .padding()
    }
}

#Preview {
    GridExampleView()
}