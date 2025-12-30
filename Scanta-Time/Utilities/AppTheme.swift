//
//  AppTheme.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  Constants.swift
//  Scan-ta-Time
//
//  App constants and theme configuration
//

import SwiftUI

struct AppTheme {
    // Colors
    static let christmasRed = Color(red: 0.78, green: 0.11, blue: 0.13)
    static let christmasGreen = Color(red: 0.0, green: 0.5, blue: 0.25)
    static let christmasGold = Color(red: 1.0, green: 0.84, blue: 0.0)
    static let snowWhite = Color.white
    static let nightBlue = Color(red: 0.1, green: 0.15, blue: 0.35)
    
    // Gradients
    static let christmasGradient = LinearGradient(
        colors: [christmasRed, christmasGreen],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
    
    static let nightGradient = LinearGradient(
        colors: [nightBlue, .black],
        startPoint: .top,
        endPoint: .bottom
    )
    
    // Spacing
    static let standardPadding: CGFloat = 20
    static let largePadding: CGFloat = 40
    
    // Animation durations
    static let quickAnimation: Double = 0.3
    static let standardAnimation: Double = 0.5
    static let slowAnimation: Double = 1.0
}

struct ScanConstants {
    static let minScanDuration: Double = 3.0
    static let maxScanDuration: Double = 5.0
    static let transitionDelay: Double = 2.0
}