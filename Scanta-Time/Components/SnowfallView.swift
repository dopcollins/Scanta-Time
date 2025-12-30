//
//  SnowfallView.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  Extensions.swift
//  Scan-ta-Time
//
//  Useful extensions for the app
//

import SwiftUI

// MARK: - View Extensions
extension View {
    func christmasGlow() -> some View {
        self
            .shadow(color: AppTheme.christmasGold.opacity(0.6), radius: 10)
            .shadow(color: AppTheme.christmasGold.opacity(0.3), radius: 20)
    }
    
    func snowEffect() -> some View {
        self.overlay(
            SnowfallView()
                .allowsHitTesting(false)
        )
    }
}

// MARK: - Double Extensions
extension Double {
    func rounded(toPlaces places: Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}

// MARK: - Snowfall Effect View
struct SnowfallView: View {
    @State private var animate = false
    
    var body: some View {
        GeometryReader { geometry in
            ForEach(0..<20, id: \.self) { index in
                Circle()
                    .fill(Color.white.opacity(0.8))
                    .frame(width: CGFloat.random(in: 3...8))
                    .position(
                        x: animate ? CGFloat.random(in: 0...geometry.size.width) : CGFloat.random(in: 0...geometry.size.width),
                        y: animate ? geometry.size.height + 10 : -10
                    )
                    .animation(
                        Animation.linear(duration: Double.random(in: 5...10))
                            .repeatForever(autoreverses: false)
                            .delay(Double.random(in: 0...3)),
                        value: animate
                    )
            }
        }
        .onAppear {
            animate = true
        }
    }
}