//
//  SwipeToStartView.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  SwipeToStartView.swift
//  Scan-ta-Time
//
//
//import SwiftUI
//import AVKit
//
//struct SwipeToStartView: View {
//    @EnvironmentObject var appFlowVM: AppFlowViewModel
//    
//    var body: some View {
//        ZStack {
//            // Background video (placeholder - you'll need to add your video)
//            Color.blue.opacity(0.8)
//                .ignoresSafeArea()
//
//            // Snowfall overlay
//            SnowfallView()
//            
//            VStack(spacing: 40) {
//                Spacer()
//                
//                // Title
//                VStack(spacing: 16) {
//                    Text("Scan-ta Time")
//                        .font(.system(size: 56, weight: .bold, design: .rounded))
//                        .foregroundStyle(
//                            LinearGradient(
//                                colors: [.white, .red.opacity(0.8)],
//                                startPoint: .topLeading,
//                                endPoint: .bottomTrailing
//                            )
//                        )
//                        
//                        .shadow(color: .black.opacity(0.3), radius: 10, x: 0, y: 5)
//                    
//                    Text("Santa doesn't judge age by years anymore\nHe judges by Christmas spirit")
//                        .font(.system(size: 18, weight: .medium))
//                        .foregroundColor(.white)
//                        .multilineTextAlignment(.center)
//                        .shadow(color: .black.opacity(0.5), radius: 5, x: 0, y: 2)
//                }
//                .padding(.bottom, 100)
//                
//                // Swipe button
//                SwipeButton(text: "Swipe to Get Started") {
//                    appFlowVM.navigateTo(.scanIntro)
//                }
//                
//                Spacer()
//            }
//        }
//    }
//}

//
//  SwipeToStartView.swift
//  Scan-ta-Time
//

import SwiftUI

struct SwipeToStartView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @State private var swipeOffset: CGFloat = 0
    @State private var isFloating = false


    
    private let sliderWidth: CGFloat = 300
    private let knobSize: CGFloat = 60
    
    var body: some View {
        ZStack {
            // MARK: - Background Gradient
            Image("scantabg")
                .resizable()
                .scaledToFill()
                .blur(radius: 2)
                .ignoresSafeArea()

            
            VStack(spacing: 20) {
                // MARK: - Text Content
                VStack(spacing: 12) {
                    
                    Text("Time to Scan-ta!")
                        .font(.system(size: 48, weight: .bold, design: .rounded))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                    
                    Text("Santa doesn't judge age by years anymore.")
                        .font(.system(size: 18, weight: .regular))
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                    Text("He judges by Christmas spirit!")
                        .font(.system(size: 20, weight: .regular))
                        .foregroundColor(.white.opacity(0.8))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                .padding(.top, 60)
                
                Spacer()
                
                // MARK: - Center Image
                ZStack {
                    Circle()
                        .fill(Color.orange.opacity(0.3))
                        .blur(radius: 50)
                        .frame(width: 250)

                    Image("hat")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 450, height: 450)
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

                
                // MARK: - Swipe Slider
                ZStack(alignment: .leading) {
                    Capsule()
                        .fill(Color.black.opacity(0.3))
                        .frame(width: sliderWidth, height: 80)
                    
                    Text("      Swipe to get started")
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.white.opacity(0.7))
                        .frame(width: sliderWidth)
                    
                    // The Draggable Knob
                    Circle()
                        .fill(.white)
                        .frame(width: knobSize, height: knobSize)
                        .padding(.leading, 10)
                        .overlay(
                            Image(systemName: "chevron.right")
                                .foregroundColor(.gray)
                                .offset(x: 5)
                        )
                        .offset(x: swipeOffset)
                        .gesture(
                            DragGesture()
                                .onChanged { value in
                                    if value.translation.width > 0 && swipeOffset <= sliderWidth - knobSize - 20 {
                                        swipeOffset = value.translation.width
                                    }
                                }
                                .onEnded { value in
                                    if swipeOffset > sliderWidth * 0.6 {
                                        // Successful swipe - navigate to next page
                                        swipeOffset = sliderWidth - knobSize - 20
                                        
                                        // Add haptic feedback
                                        let impact = UIImpactFeedbackGenerator(style: .medium)
                                        impact.impactOccurred()
                                        
                                        // Navigate after a short delay
                                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                            appFlowVM.navigateTo(.scanIntro)
                                        }
                                    } else {
                                        withAnimation(.spring()) {
                                            swipeOffset = 0
                                        }
                                    }
                                }
                        )
                }
                .padding(.bottom, 50)
            }
        }
    }
}
