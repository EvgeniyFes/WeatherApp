//
//  LocationService.swift
//  WeatherApp
//
//  Created by evgeniyf on 24.02.2026.
//

import Foundation
import CoreLocation

protocol LocationService {
    var isAuthorized: Bool { get }
    func requestLocation() async -> CLLocationCoordinate2D
}

private enum Constants {
    static let MOSCOW = CLLocationCoordinate2D(latitude: 55.7558, longitude: 37.6176)
}

final class LocationServiceImpl: NSObject, LocationService {

    private let manager = CLLocationManager()

    private var authContinuation: CheckedContinuation<Bool, Never>?
    private var locationContinuation: CheckedContinuation<CLLocationCoordinate2D, Never>?

    override init() {
        super.init()
        manager.delegate = self
        manager.desiredAccuracy = kCLLocationAccuracyHundredMeters
    }

    @MainActor
    func requestLocation() async -> CLLocationCoordinate2D {
        let authorized = await ensureAuthorization()

        guard authorized else {
            return Constants.MOSCOW
        }

        return await requestCurrentLocation()
    }
    
    var isAuthorized: Bool {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse,
             .authorizedAlways:
            return true
        default:
            return false
        }
    }
}

private extension LocationServiceImpl {

    @MainActor
    func ensureAuthorization() async -> Bool {
        switch manager.authorizationStatus {
        case .authorizedWhenInUse,
             .authorizedAlways:
            return true

        case .denied,
             .restricted:
            return false

        case .notDetermined:
            return await withCheckedContinuation { continuation in
                authContinuation = continuation
                manager.requestWhenInUseAuthorization()
            }

        @unknown default:
            return false
        }
    }

    @MainActor
    private func requestCurrentLocation() async -> CLLocationCoordinate2D {
        await withCheckedContinuation { continuation in
            locationContinuation = continuation
            manager.requestLocation()
        }
    }
}

extension LocationServiceImpl: CLLocationManagerDelegate {

    func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        guard let continuation = authContinuation else { return }

        continuation.resume(returning: isAuthorized)
        authContinuation = nil
    }

    func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else {
            locationContinuation?.resume(returning: Constants.MOSCOW)
            locationContinuation = nil
            return
        }

        locationContinuation?.resume(returning: location.coordinate)
        locationContinuation = nil
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: Error) {
        locationContinuation?.resume(returning: Constants.MOSCOW)
        locationContinuation = nil
    }
}
