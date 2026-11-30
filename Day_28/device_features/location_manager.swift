import SwiftUI
import CoreLocation
import Combine

final class Day28LocationManager:
    NSObject,
    ObservableObject,
    CLLocationManagerDelegate {

    private let manager = CLLocationManager()

    @Published private(set) var location: CLLocation?

    @Published private(set) var message =
        "Tap to request location"

    private var pending = false

    override init() {
        super.init()

        manager.delegate = self

        manager.desiredAccuracy =
            kCLLocationAccuracyHundredMeters
    }

    func request() {
        pending = true

        switch manager.authorizationStatus {

        case .notDetermined:
            manager.requestWhenInUseAuthorization()

        case .authorizedWhenInUse, .authorizedAlways:
            pending = false
            message = "Finding location..."
            manager.requestLocation()

        case .denied, .restricted:
            pending = false
            message = "Location access unavailable. Check Settings."

        @unknown default:
            pending = false
            message = "Unknown authorization status"
        }
    }

    func locationManagerDidChangeAuthorization(
        _ manager: CLLocationManager
    ) {
        if pending {
            request()
        }
    }

    func locationManager(
        _ manager: CLLocationManager,
        didUpdateLocations locations: [CLLocation]
    ) {
        location = locations.last

        message = location == nil
            ? "No location available"
            : "Location received"
    }

    func locationManager(
        _ manager: CLLocationManager,
        didFailWithError error: Error
    ) {
        message = error.localizedDescription
    }
}