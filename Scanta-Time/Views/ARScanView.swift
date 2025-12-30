//
//  ARScanView.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  ARScanView.swift
//  Scan-ta-Time
//

import SwiftUI
import ARKit

struct ARScanView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @StateObject private var scanVM = ARScanViewModel()
    @State private var countdown: Int = 5
    @State private var isCountingDown: Bool = true
    
    var body: some View {
        ZStack {
            // AR Camera View
            ARViewContainer(faceTrackingManager: scanVM.faceTrackingManager)
                .ignoresSafeArea()
            
            // Countdown Overlay
            if isCountingDown {
                ZStack {
                    Color.black.opacity(0.7)
                        .ignoresSafeArea()
                    
                    VStack(spacing: 30) {
                        Text("Get Ready!")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundColor(.white)
                        
                        Text("\(countdown)")
                            .font(.system(size: 120, weight: .bold))
                            .foregroundColor(.white)
                            .scaleEffect(countdown > 0 ? 1.2 : 1.0)
                            .animation(.spring(), value: countdown)
                        
                        Text("Position the person's face")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white.opacity(0.8))
                    }
                }
            }
            
            // Scanning Overlay UI
            if !isCountingDown {
                VStack {
                    // Top status
                    VStack(spacing: 12) {
                        Text("Calculating Your Spirit...")
                            .font(.system(size: 24, weight: .bold))
                            .foregroundColor(.white)
                            .shadow(color: .black.opacity(0.5), radius: 5)
                        
                        // Smile percentage display
                        HStack(spacing: 8) {
                            Text("😊")
                                .font(.system(size: 30))
                            
                            Text("\(Int(scanVM.smilePercentage * 100))%")
                                .font(.system(size: 48, weight: .bold))
                                .foregroundColor(.white)
                                .shadow(color: .black.opacity(0.5), radius: 5)
                        }
                        .padding(.horizontal, 30)
                        .padding(.vertical, 15)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color.black.opacity(0.3))
                                .blur(radius: 10)
                        )
                    }
                    .padding(.top, 60)
                    
                    Spacer()
                    
                    // Instructions
                    if !scanVM.faceTrackingManager.isFaceDetected {
                        Text("Keep the face in camera view")
                            .font(.system(size: 18, weight: .medium))
                            .foregroundColor(.white)
                            
                            
                            .padding(.bottom, 40)
                    }
                }
            }
        }
        .onAppear {
            startCountdown()
        }
        .onDisappear {
            scanVM.stopScanning()
        }
        .onChange(of: scanVM.scanResult) { result in
            if let result = result {
                appFlowVM.completeScan(result: result)
            }
        }
    }
    
    private func startCountdown() {
        Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { timer in
            if countdown > 1 {
                countdown -= 1
            } else if countdown == 1 {
                countdown -= 1
                // Start scanning after countdown
                DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                    isCountingDown = false
                    scanVM.startScanning()
                }
                timer.invalidate()
            }
        }
    }
}

struct ARViewContainer: UIViewRepresentable {
    let faceTrackingManager: FaceTrackingManager
    
    func makeUIView(context: Context) -> ARSCNView {
        return faceTrackingManager.setupARView()
    }
    
    func updateUIView(_ uiView: ARSCNView, context: Context) {}
}
