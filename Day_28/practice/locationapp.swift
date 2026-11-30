import SwiftUI
import MapKit
import CoreLocation

struct Day28LocationApp: View {

    @StateObject private var model =
        Day28LocationManager()

    @State private var position: MapCameraPosition =
        .automatic

    var body: some View {
        NavigationStack {
            VStack(spacing: 12) {

                Map(position: $position) {
                    if let location = model.location {
                        Marker(
                            "Received location",
                            coordinate: location.coordinate
                        )
                    }
                }

                Text(model.message)
                    .font(.subheadline)

                if let location = model.location {
                    Text(
                        "Lat: \(location.coordinate.latitude, specifier: "%.4f")"
                    )

                    Text(
                        "Lon: \(location.coordinate.longitude, specifier: "%.4f")"
                    )
                }

                Button(
                    "Find my location",
                    action: model.request
                )
                .buttonStyle(.borderedProminent)
                .padding(.bottom)
            }
            .navigationTitle("Location")
            .onChange(of: model.location) { _, location in

                guard let location else { return }

                position = .region(
                    MKCoordinateRegion(
                        center: location.coordinate,
                        span: MKCoordinateSpan(
                            latitudeDelta: 0.02,
                            longitudeDelta: 0.02
                        )
                    )
                )
            }
        }
    }
}

#Preview {
    Day28LocationApp()
}