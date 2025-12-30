//
//  ARScanViewModel.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  ARScanViewModel.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

class ARScanViewModel: ObservableObject {
    @Published var smilePercentage: Float = 0.0
    @Published var isScanning: Bool = false
    @Published var scanResult: ScanResult?
    
    let faceTrackingManager = FaceTrackingManager()
    private var cancellables = Set<AnyCancellable>()
    private var stabilityTimer: Timer?
    
    init() {
        // Observe face tracking manager updates
        faceTrackingManager.$smilePercentage
            .sink { [weak self] percentage in
                self?.smilePercentage = percentage
            }
            .store(in: &cancellables)
    }
    
    func startScanning() {
        isScanning = true
        faceTrackingManager.startTracking()
        
        // Check for stable reading every 0.5 seconds
        stabilityTimer = Timer.scheduledTimer(withTimeInterval: 0.5, repeats: true) { [weak self] _ in
            self?.checkStability()
        }
    }
    
    func stopScanning() {
        isScanning = false
        faceTrackingManager.stopTracking()
        stabilityTimer?.invalidate()
        stabilityTimer = nil
    }
    
    func resetScan() {
        faceTrackingManager.resetTracking()
        smilePercentage = 0.0
        scanResult = nil
    }
    
    private func checkStability() {
        guard faceTrackingManager.isStableReading else { return }
        
        // Create scan result
        scanResult = ScanResult(smilePercentage: smilePercentage)
        
        // Stop scanning and timer
        stopScanning()
    }
    
    deinit {
        stabilityTimer?.invalidate()
    }
}