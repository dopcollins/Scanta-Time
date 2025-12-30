//
//  ScanIntroView.swift
//  Scan-ta-Time
//

import SwiftUI

struct ScanIntroView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @State private var isFloating = false
    @State private var isAnimating = false
    
    var body: some View {
        ZStack {
            // Background
            Image("pg2bg")
                .resizable()
                .scaledToFill()
                .blur(radius: 2)
                .ignoresSafeArea()
            
            // Snowfall
            SnowfallView()
            
            VStack(spacing: 60) {
                
                
                VStack(spacing: 20) {
                    Text("Scan a Face")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("To Analyze Christmas Spirit Age")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                }
                
                
                
                // Floating Santa Hat Icon
                ZStack {
                    Circle()
                        .fill(Color.orange.opacity(0.3))
                        .blur(radius: 50)
                        .frame(width: 250)

                    Image("prsnt")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 300, height: 300)
                        .offset(y: isFloating ? -14 : 14)
                        .rotationEffect(.degrees(isFloating ? -2 : 2))
                        .animation(
                            .easeInOut(duration: 2.5)
                                .repeatForever(autoreverses: true),
                            value: isFloating
                        )
                }
                .onAppear {
                    isFloating = true
                }
                
               
                
                // Start button
                Button(action: {
                    appFlowVM.navigateTo(.arScan)
                }) {
                    Text("Start Scanning")
                        .font(.system(size: 22, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 250, height: 60)
                        .background(
                            LinearGradient(
                                colors: [Color.red, Color.red.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(30)
                        .shadow(color: .red.opacity(0.5), radius: 10, x: 0, y: 5)
                }
                .scaleEffect(isAnimating ? 1.05 : 1.0)
                
                
                
            }
        }
        .onAppear {
            isAnimating = true
        }
    }
}
