//
//  ARFaceDetectionService.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  ARFaceDetectionService.swift
//  Scan-ta-Time
//
//  Service for detecting faces and smile percentage using ARKit
//

import ARKit
import Combine

class ARFaceDetectionService: NSObject, ObservableObject {
    @Published var smilePercentage: Double = 0.0
    @Published var isFaceDetected: Bool = false
    
    private var session: ARSession?
    private var stableReadings: [Double] = []
    private let requiredStableReadings = 10 // Need 10 consistent readings
    
    func startSession(with session: ARSession) {
        self.session = session
        
        guard ARFaceTrackingConfiguration.isSupported else {
            print("Face tracking not supported on this device")
            return
        }
        
        let configuration = ARFaceTrackingConfiguration()
        configuration.isLightEstimationEnabled = true
        session.run(configuration, options: [.resetTracking, .removeExistingAnchors])
        session.delegate = self
    }
    
    func stopSession() {
        session?.pause()
        stableReadings.removeAll()
    }
    
    func resetReadings() {
        stableReadings.removeAll()
        smilePercentage = 0.0
    }
    
    private func calculateSmilePercentage(from anchor: ARFaceAnchor) -> Double {
        guard let blendShapes = anchor.blendShapes as? [ARFaceAnchor.BlendShapeLocation: NSNumber] else {
            return 0.0
        }
        
        // Get left and right smile values
        let smileLeft = blendShapes[.mouthSmileLeft]?.doubleValue ?? 0.0
        let smileRight = blendShapes[.mouthSmileRight]?.doubleValue ?? 0.0
        
        // Average and convert to percentage
        let averageSmile = (smileLeft + smileRight) / 2.0
        return min(averageSmile * 100, 100.0)
    }
    
    var isReadingStable: Bool {
        return stableReadings.count >= requiredStableReadings
    }
    
    var averageStableReading: Double {
        guard !stableReadings.isEmpty else { return 0.0 }
        return stableReadings.reduce(0, +) / Double(stableReadings.count)
    }
}

// MARK: - ARSessionDelegate
extension ARFaceDetectionService: ARSessionDelegate {
    func session(_ session: ARSession, didUpdate anchors: [ARAnchor]) {
        guard let faceAnchor = anchors.first as? ARFaceAnchor else {
            DispatchQueue.main.async {
                self.isFaceDetected = false
            }
            return
        }
        
        DispatchQueue.main.async {
            self.isFaceDetected = true
            let currentSmile = self.calculateSmilePercentage(from: faceAnchor)
            self.smilePercentage = currentSmile
            
            // Add to stable readings
            self.stableReadings.append(currentSmile)
            if self.stableReadings.count > self.requiredStableReadings {
                self.stableReadings.removeFirst()
            }
        }
    }
}