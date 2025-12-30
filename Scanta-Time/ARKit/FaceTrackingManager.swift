//
//  FaceTrackingManager.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  FaceTrackingManager.swift
//  Scan-ta-Time
//

import ARKit
import SwiftUI
import Combine

class FaceTrackingManager: NSObject, ObservableObject, ARSCNViewDelegate {
    @Published var smilePercentage: Float = 0.0
    @Published var isFaceDetected: Bool = false
    
    private var arView: ARSCNView?
    private var smileReadings: [Float] = []
    private let stabilityThreshold = 15 // Number of readings for stability
    
    func setupARView() -> ARSCNView {
        let arView = ARSCNView()
        arView.delegate = self
        arView.automaticallyUpdatesLighting = true
        self.arView = arView
        return arView
    }
    
    func startTracking() {
        // Check if face tracking is supported
        guard ARFaceTrackingConfiguration.isSupported else {
            print("Face tracking not supported on this device")
            return
        }
        
        // Use front camera with face tracking
        let configuration = ARFaceTrackingConfiguration()
        configuration.isLightEstimationEnabled = true
        
        // Optional: Set maximum number of tracked faces (default is 1)
        configuration.maximumNumberOfTrackedFaces = 1
        
        arView?.session.run(configuration, options: [.resetTracking, .removeExistingAnchors])
    }
    
    func stopTracking() {
        arView?.session.pause()
        smileReadings.removeAll()
    }
    
    func resetTracking() {
        smileReadings.removeAll()
        smilePercentage = 0.0
        isFaceDetected = false
    }
    
    var isStableReading: Bool {
        return smileReadings.count >= stabilityThreshold
    }
    
    // MARK: - ARSCNViewDelegate
    
    func renderer(_ renderer: SCNSceneRenderer, didUpdate node: SCNNode, for anchor: ARAnchor) {
        guard let faceAnchor = anchor as? ARFaceAnchor else { return }
        
        DispatchQueue.main.async {
            self.isFaceDetected = true
            self.updateSmilePercentage(from: faceAnchor)
        }
    }
    
    func renderer(_ renderer: SCNSceneRenderer, didRemove node: SCNNode, for anchor: ARAnchor) {
        guard anchor is ARFaceAnchor else { return }
        
        DispatchQueue.main.async {
            self.isFaceDetected = false
        }
    }
    
    private func updateSmilePercentage(from faceAnchor: ARFaceAnchor) {
        let smileLeft = faceAnchor.blendShapes[.mouthSmileLeft]?.floatValue ?? 0
        let smileRight = faceAnchor.blendShapes[.mouthSmileRight]?.floatValue ?? 0
        
        let averageSmile = (smileLeft + smileRight) / 2.0
        
        // Store reading for stability check
        smileReadings.append(averageSmile)
        if smileReadings.count > stabilityThreshold {
            smileReadings.removeFirst()
        }
        
        // Update published smile percentage (0 to 1 range)
        smilePercentage = averageSmile
    }
}
