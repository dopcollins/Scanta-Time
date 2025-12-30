//
//  HapticManager.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  HapticManager.swift
//  Scan-ta-Time
//
//  Service for haptic feedback
//

import UIKit
import Combine

class HapticManager {
    static let shared = HapticManager()
    
    private init() {}
    
    func impact(_ style: UIImpactFeedbackGenerator.FeedbackStyle) {
        let generator = UIImpactFeedbackGenerator(style: style)
        generator.impactOccurred()
    }
    
    func notification(_ type: UINotificationFeedbackGenerator.FeedbackType) {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(type)
    }
    
    func selection() {
        let generator = UISelectionFeedbackGenerator()
        generator.selectionChanged()
    }
}
