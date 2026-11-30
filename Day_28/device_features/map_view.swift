import SwiftUI
import MapKit

struct Day28MapView: View {

    private let coordinate = CLLocationCoordinate2D(
        latitude: 11.0168,
        longitude: 76.9558
    )

    var body: some View {
        Map(
            initialPosition: .region(
                MKCoordinateRegion(
                    center: coordinate,
                    span: MKCoordinateSpan(
                        latitudeDelta: 0.1,
                        longitudeDelta: 0.1
                    )
                )
            )
        ) {
            Marker("Coimbatore", coordinate: coordinate)
        }
    }
}

#Preview {
    Day28MapView()
}