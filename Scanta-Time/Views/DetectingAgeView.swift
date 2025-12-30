//
//  DetectingAgeView.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  DetectingAgeView.swift
//  Scan-ta-Time
//

import SwiftUI

struct DetectingAgeView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @State private var displayedPercentage: Int = 0
    @State private var showDetails = false
    
    var scanResult: ScanResult {
        appFlowVM.scanResult ?? ScanResult(smilePercentage: 0)
    }
    
//    var body: some View {
//        ZStack {
//            // Background
//            Image("pg4bg")
//                .resizable()
//                .scaledToFill()
//                .blur(radius: 2)
//                .ignoresSafeArea()
//            
//            // Snowfall
//            SnowfallView()
//            
//            VStack(spacing: 40) {
//                Spacer()
//                
//                // Spirit Age Icon
//                Text(spiritAgeEmoji)
//                    .font(.system(size: 120))
//                    .scaleEffect(showDetails ? 1.0 : 0.5)
//                    .opacity(showDetails ? 1.0 : 0)
//                
//                // Results
//                VStack(spacing: 20) {
//                    // Smile percentage
//                    HStack(spacing: 12) {
//                        Text("Christmas Spirit:")
//                            .font(.system(size: 24, weight: .semibold))
//                            .foregroundColor(.white)
//                        
//                        Text("\(displayedPercentage)%")
//                            .font(.system(size: 48, weight: .bold))
//                            .foregroundColor(.white)
//                    }
//                    .opacity(showDetails ? 1.0 : 0)
//                    
//                    // Spirit age name
//                    Text(spiritAge.rawValue)
//                        .font(.system(size: 36, weight: .bold))
//                        .foregroundColor(.white)
//                        .multilineTextAlignment(.center)
//                        .opacity(showDetails ? 1.0 : 0)
//                    
//                    // Message
//                    Text(spiritAge.message)
//                        .font(.system(size: 20, weight: .medium))
//                        .foregroundColor(.white.opacity(0.9))
//                        .multilineTextAlignment(.center)
//                        .padding(.horizontal, 40)
//                        .opacity(showDetails ? 1.0 : 0)
//                }
//                
//                Spacer()
//                
//                // See Gifts button
//                Button(action: {
//                    appFlowVM.showGifts()
//                }) {
//                    Text("See Your Gifts")
//                        .font(.system(size: 22, weight: .semibold))
//                        .foregroundColor(.white)
//                        .frame(width: 250, height: 60)
//                        .cornerRadius(30)
//                        .shadow(color: .green.opacity(0.5), radius: 10, x: 0, y: 5)
//                }
//                .opacity(showDetails ? 1.0 : 0)
//                .padding(.bottom, 60)
//            }
//        }
//        .onAppear {
//            animateResults()
//        }
//    }
    
    var body: some View {
        ZStack {
            // Background
            Image("pg4bg")
                .resizable()
                .scaledToFill()
                .blur(radius: 2)
                .ignoresSafeArea()
            
            // Snowfall
            SnowfallView()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Spirit Age Icon
                Text(spiritAgeEmoji)
                    .font(.system(size: 120))
                    .scaleEffect(showDetails ? 1.0 : 0.5)
                    .opacity(showDetails ? 1.0 : 0)
                
                // Results
                VStack(spacing: 20) {
                    // Smile percentage
                    HStack(spacing: 12) {
                        Text("Christmas Spirit:")
                            .font(.system(size: 24, weight: .semibold))
                            .foregroundColor(.white)
                        
                        Text("\(displayedPercentage)%")
                            .font(.system(size: 48, weight: .bold))
                            .foregroundColor(.white)
                    }
                    .opacity(showDetails ? 1.0 : 0)
                    
                    // Spirit age name
                    Text(spiritAge.rawValue)
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .opacity(showDetails ? 1.0 : 0)
                    
                    // Message
                    Text(spiritAge.message)
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                        .opacity(showDetails ? 1.0 : 0)
                }
                
                Spacer()
                
                // See Gifts Button — Liquid Glass
                Button(action: {
                    appFlowVM.showGifts()
                }) {
                    Text("See Your Gifts")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 250, height: 60)
                        .background(
                            ZStack {
                                // Glass blur base
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(.ultraThinMaterial)
                                
                                // Liquid tint
                                RoundedRectangle(cornerRadius: 30)
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color.green.opacity(0.35),
                                                Color.white.opacity(0.12)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                
                                // Glass highlight edge
                                RoundedRectangle(cornerRadius: 30)
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.6),
                                                Color.white.opacity(0.15)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        ),
                                        lineWidth: 1
                                    )
                            }
                        )
                        .shadow(color: .green.opacity(0.45), radius: 14, x: 0, y: 8)
                }
                .opacity(showDetails ? 1.0 : 0)
                .scaleEffect(showDetails ? 1.0 : 0.9)
                .animation(.spring(response: 0.5, dampingFraction: 0.75), value: showDetails)
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            animateResults()
        }
    }

    private var spiritAge: SpiritAge {
        scanResult.spiritAge
    }
    
    private var spiritAgeEmoji: String {
        switch spiritAge {
        case .grinch: return "😠"
        case .skeptic: return "😐"
        case .jolly: return "😊"
        case .cindyLou: return "🤩"
        }
    }
    
    private func animateResults() {
        // Animate percentage counting
        let targetPercentage = Int(scanResult.smilePercentage * 100)
        let duration = 1.5
        let steps = 30
        
        for i in 0...steps {
            DispatchQueue.main.asyncAfter(deadline: .now() + (duration / Double(steps)) * Double(i)) {
                // Use proportional calculation instead of increment
                let progress = Double(i) / Double(steps)
                displayedPercentage = Int(progress * Double(targetPercentage))
            }
        }
        
        // Ensure we hit the exact target at the end
        DispatchQueue.main.asyncAfter(deadline: .now() + duration + 0.1) {
            displayedPercentage = targetPercentage
        }
        
        // Show details with animation
        withAnimation(.spring(duration: 0.8).delay(0.5)) {
            showDetails = true
        }
    }
}
