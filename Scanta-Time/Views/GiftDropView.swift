//
//  GiftDropView.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

struct GiftDropView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @StateObject private var giftVM: GiftSelectionViewModel
    
    @State private var animatingGifts: [UUID: Bool] = [:]
    @State private var showDeliveryConfirmation = false
    
    init() {
        let spiritAge = SpiritAge.grinch // Placeholder, will be set properly
        _giftVM = StateObject(wrappedValue: GiftSelectionViewModel(spiritAge: spiritAge))
    }
    
    var body: some View {
        ZStack {
            // Background
            Image("pg5bg")
                .resizable()
                .scaledToFill()
                .blur(radius: 2)
                .ignoresSafeArea()
                         
            SnowfallView()
            
            VStack(spacing: 30) {
                // Title
                VStack(spacing: 8) {
                    Text("Your Gifts Await!")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text(instructionText)
                        .font(.system(size: 18, weight: .medium))
                        .foregroundColor(.white.opacity(0.9))
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 40)
                }
                .padding(.top, 60)
                
                // Scrollable gifts area at the top
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(giftVM.giftItems) { giftItem in
                            TappableGift(giftItem: giftItem) {
                                handleGiftTap(gift: giftItem.gift)
                            }
                        }
                    }
                    .padding(.horizontal, 40)
                    .padding(.vertical, 20)
                }
                .frame(height: 120)
                
                Spacer()
                
                // Gift box with selected gifts
                VStack(spacing: 20) {
                    GiftBoxView(selectedGifts: giftVM.selectedGifts)
                    
                    // Selected gifts display
                    if !giftVM.selectedGifts.isEmpty {
                        HStack(spacing: 12) {
                            Text("Selected:")
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.white)
                            
                            ForEach(giftVM.selectedGifts, id: \.self) { gift in
                                Text(gift.emoji)
                                    .font(.system(size: 30))
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 15)
                                .fill(Color.black.opacity(0.3))
                        )
                    }
                }
                
                Spacer()
                
                // Confirm button
                Button(action: {
                    showDeliveryConfirmation = true
                }) {
                    Text("Confirm Gifts")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 280, height: 55)
                        .background(
                            LinearGradient(
                                colors: giftVM.canProceed ?
                                    [Color.green, Color.green.opacity(0.8)] :
                                    [Color.gray, Color.gray.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(28)
                        .shadow(
                            color: giftVM.canProceed ?
                                Color.green.opacity(0.5) : Color.clear,
                            radius: 10, x: 0, y: 5
                        )
                }
                .disabled(!giftVM.canProceed)
                .padding(.bottom, 40)
            }
        }
        .onAppear {
            setupGiftViewModel()
        }
        .fullScreenCover(isPresented: $showDeliveryConfirmation) {
            DeliveryConfirmationView()
                .environmentObject(appFlowVM)
        }
    }
    
    private var instructionText: String {
        let spiritAge = appFlowVM.scanResult?.spiritAge ?? .grinch
        
        switch spiritAge {
        case .grinch, .skeptic:
            return "Here's what you get!"
        case .jolly:
            return "Tap to select 1 gift"
        case .cindyLou:
            return "Tap to select 2 gifts"
        }
    }
    
    private func setupGiftViewModel() {
        if let spiritAge = appFlowVM.scanResult?.spiritAge {
            giftVM.spiritAge = spiritAge
            giftVM.resetSelection()
        }
    }
    
    private func handleGiftTap(gift: Gift) {
        // Add haptic feedback
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()
        
        // Toggle gift selection
        if giftVM.selectedGifts.contains(gift) {
            giftVM.deselectGift(gift)
        } else {
            giftVM.selectGift(gift)
        }
    }
}

// Delivery Confirmation View
struct DeliveryConfirmationView: View {
    @EnvironmentObject var appFlowVM: AppFlowViewModel
    @State private var showConfetti = false
    
    var body: some View {
        ZStack {
            // Background
            Image("pg5bg")
                .resizable()
                .scaledToFill()
                .blur(radius: 2)
                .ignoresSafeArea()
            
            ConfettiView()
            
            VStack(spacing: 40) {
                Spacer()
                
                // Success emoji
                Text("🎉")
                    .font(.system(size: 100))
                    .scaleEffect(showConfetti ? 1.0 : 0.5)
                    .opacity(showConfetti ? 1.0 : 0.0)
                
                // Hooray text
                VStack(spacing: 16) {
                    Text("Hooray!")
                        .font(.system(size: 48, weight: .bold))
                        .foregroundColor(.white)
                    
                    Text("Gifts Delivered")
                        .font(.system(size: 28, weight: .semibold))
                        .foregroundColor(.white.opacity(0.9))
                }
                .scaleEffect(showConfetti ? 1.0 : 0.8)
                .opacity(showConfetti ? 1.0 : 0.0)
                
                Spacer()
                
                // Scan Another Person button
                Button(action: {
                    appFlowVM.startNewScan()
                }) {
                    Text("Scan Another Person")
                        .font(.system(size: 20, weight: .semibold))
                        .foregroundColor(.white)
                        .frame(width: 280, height: 55)
                        .background(
                            LinearGradient(
                                colors: [Color.blue, Color.blue.opacity(0.8)],
                                startPoint: .leading,
                                endPoint: .trailing
                            )
                        )
                        .cornerRadius(28)
                        .shadow(
                            color: Color.blue.opacity(0.5),
                            radius: 10, x: 0, y: 5
                        )
                }
                .padding(.bottom, 60)
            }
        }
        .onAppear {
            // Trigger haptic feedback
            triggerHapticFeedback()
            
            withAnimation(.spring(response: 0.6, dampingFraction: 0.7)) {
                showConfetti = true
            }
        }
    }
    
    private func triggerHapticFeedback() {
        let generator = UINotificationFeedbackGenerator()
        generator.notificationOccurred(.success)
        
        // Additional haptic bursts over 2 seconds
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
            let impact = UIImpactFeedbackGenerator(style: .medium)
            impact.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            let impact = UIImpactFeedbackGenerator(style: .medium)
            impact.impactOccurred()
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            let impact = UIImpactFeedbackGenerator(style: .light)
            impact.impactOccurred()
        }
    }
}

// Confetti Popper View
struct ConfettiView: View {
    @State private var confettiPieces: [ConfettiPiece] = []
    @State private var isAnimating = false
    
    var body: some View {
        GeometryReader { geometry in
            ZStack {
                ForEach(confettiPieces) { piece in
                    ConfettiShape(color: piece.color)
                        .frame(width: piece.size, height: piece.size)
                        .position(
                            x: isAnimating ? piece.endX : piece.startX,
                            y: isAnimating ? geometry.size.height + 50 : piece.startY
                        )
                        .rotationEffect(.degrees(isAnimating ? piece.rotation : 0))
                        .opacity(isAnimating ? 0 : 1)
                }
            }
        }
        .ignoresSafeArea()
        .onAppear {
            generateConfetti()
            withAnimation(.easeIn(duration: 2.0)) {
                isAnimating = true
            }
        }
    }
    
    private func generateConfetti() {
        confettiPieces = (0..<350).map { _ in
            ConfettiPiece(
                startX: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                startY: CGFloat.random(in: -100...0),
                endX: CGFloat.random(in: 0...UIScreen.main.bounds.width),
                size: CGFloat.random(in: 8...16),
                color: [.red, .blue, .green, .yellow, .orange, .purple, .pink].randomElement() ?? .red,
                rotation: Double.random(in: 360...1080)
            )
        }
    }
}

struct ConfettiPiece: Identifiable {
    let id = UUID()
    let startX: CGFloat
    let startY: CGFloat
    let endX: CGFloat
    let size: CGFloat
    let color: Color
    let rotation: Double
}

struct ConfettiShape: View {
    let color: Color
    
    var body: some View {
        RoundedRectangle(cornerRadius: 3)
            .fill(color)
    }
}

// Tappable Gift View
struct TappableGift: View {
    let giftItem: GiftItem
    let onTap: () -> Void
    
    @State private var floatingOffset: CGFloat = 0
    @State private var isPressed = false
    
    var body: some View {
        Button(action: {
            onTap()
        }) {
            ZStack {
                // Selection ring
                if giftItem.isDropped {
                    Circle()
                        .stroke(Color.green, lineWidth: 3)
                        .frame(width: 80, height: 80)
                        .shadow(color: Color.green.opacity(0.5), radius: 10)
                }
                
                Text(giftItem.gift.emoji)
                    .font(.system(size: 60))
                    .offset(y: floatingOffset)
                    .scaleEffect(isPressed ? 0.9 : 1.0)
                    .opacity(giftItem.isDropped ? 0.7 : 1.0)
            }
        }
        .buttonStyle(PlainButtonStyle())
        .onAppear {
            startFloatingAnimation()
        }
        .simultaneousGesture(
            DragGesture(minimumDistance: 0)
                .onChanged { _ in
                    isPressed = true
                }
                .onEnded { _ in
                    isPressed = false
                }
        )
    }
    
    private func startFloatingAnimation() {
        withAnimation(
            Animation.easeInOut(duration: Double.random(in: 2...3))
                .repeatForever(autoreverses: true)
        ) {
            floatingOffset = CGFloat.random(in: -8...8)
        }
    }
}

// Gift Box View with selected gifts display
struct GiftBoxView: View {
    let selectedGifts: [Gift]
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 20)
                .fill(
                    LinearGradient(
                        colors: selectedGifts.isEmpty ?
                            [Color.gray.opacity(0.2), Color.gray.opacity(0.1)] :
                            [Color.green.opacity(0.3), Color.green.opacity(0.1)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
                .frame(width: 250, height: 200)
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(
                            selectedGifts.isEmpty ? Color.gray.opacity(0.5) : Color.green,
                            lineWidth: 3
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(
                                    selectedGifts.isEmpty ? Color.clear : Color.green.opacity(0.3),
                                    lineWidth: 8
                                )
                        )
                )
            
            if selectedGifts.isEmpty {
                VStack(spacing: 8) {
                    Text("🎁")
                        .font(.system(size: 50))
                    Text("Tap gifts above")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.gray)
                }
            } else {
                // Display selected gifts in the box
                HStack(spacing: 15) {
                    ForEach(selectedGifts, id: \.self) { gift in
                        Text(gift.emoji)
                            .font(.system(size: 70))
                            .transition(.scale.combined(with: .opacity))
                    }
                }
            }
        }
        .animation(.spring(response: 0.5, dampingFraction: 0.7), value: selectedGifts.count)
    }
}
