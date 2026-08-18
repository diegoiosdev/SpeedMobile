//
//  SpeedMonitorViewModel.swift
//  SpeedMobile
//
//  Created by Diego Fernando on 17/08/26.
//

import Foundation
import CoreLocation
import UIKit
import Combine

@MainActor
final class SpeedMonitorViewModel: NSObject, ObservableObject {
    @Published var selectedVehicle: VehicleType = .car
    @Published var speedLimitInput: String = "80"
    @Published var currentSpeedKmh: Double = 0.0
    @Published var isOverSpeedLimit: Bool = false
    @Published var isMonitoringActive: Bool = false
    
    private let locationManager = CLLocationManager()
    
    override init() {
        super.init()
        configureLocationManager()
    }
    
    private func configureLocationManager() {
        locationManager.delegate = self
        locationManager.desiredAccuracy = kCLLocationAccuracyBestForNavigation
        locationManager.activityType = .automotiveNavigation
    }
    
    func toggleMonitoringState() {
        if isMonitoringActive {
            stopMonitoring()
        } else {
            startMonitoring()
        }
    }
    
    func startMonitoring() {
        let status = locationManager.authorizationStatus
        
        switch status {
        case .notDetermined:
            locationManager.requestAlwaysAuthorization()
        case .authorizedAlways, .authorizedWhenInUse:
            locationManager.startUpdatingLocation()
            isMonitoringActive = true
        case .denied, .restricted:
            isMonitoringActive = false
            print("Location access denied by user.")
        @unknown default:
            break
        }
    }
    
    func stopMonitoring() {
        locationManager.stopUpdatingLocation()
        isMonitoringActive = false
        currentSpeedKmh = 0.0
        isOverSpeedLimit = false
    }
    
    private func evaluateSpeedLimit() {
        guard let speedLimit = Double(speedLimitInput), speedLimit > 0 else {
            isOverSpeedLimit = false
            return
        }
        
        isOverSpeedLimit = currentSpeedKmh > speedLimit
        
        if isOverSpeedLimit {
            triggerHapticFeedback()
        }
    }
    
    private func triggerHapticFeedback() {
        let feedbackGenerator = UINotificationFeedbackGenerator()
        feedbackGenerator.notificationOccurred(.error)
    }
}

extension SpeedMonitorViewModel: CLLocationManagerDelegate {
    nonisolated func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
        guard let location = locations.last else { return }
        
        let speedInMps = location.speed
        guard speedInMps >= 0 else { return }
        
        let calculatedSpeedKmh = speedInMps * 3.6
        
        Task { @MainActor in
            self.currentSpeedKmh = calculatedSpeedKmh
            self.evaluateSpeedLimit()
        }
    }
    
    nonisolated func locationManagerDidChangeAuthorization(_ manager: CLLocationManager) {
        let status = manager.authorizationStatus
        Task { @MainActor in
            if status == .authorizedAlways || status == .authorizedWhenInUse {
                if self.isMonitoringActive {
                    manager.startUpdatingLocation()
                }
            } else {
                self.isMonitoringActive = false
            }
        }
    }
}
