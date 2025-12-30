//
//  SwipeButton.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  SwipeButton.swift
//  Scan-ta-Time
//

import SwiftUI

struct SwipeButton: View {
    let text: String
    let action: () -> Void
    
    @State private var offset: CGFloat = 0
    @State private var isCompleted = false
    
    private let buttonWidth: CGFloat = 300
    private let buttonHeight: CGFloat = 60
    private let thumbSize: CGFloat = 50
    
    var body: some View {
        ZStack(alignment: .leading) {
            // Background track
            RoundedRectangle(cornerRadius: buttonHeight / 2)
                .fill(
                    LinearGradient(
                        colors: [Color.red.opacity(0.7), Color.red],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .frame(width: buttonWidth, height: buttonHeight)
                .overlay(
                    RoundedRectangle(cornerRadius: buttonHeight / 2)
                        .stroke(Color.white.opacity(0.3), lineWidth: 2)
                )
            
            // Text
            HStack {
                Spacer()
                Text(text)
                    .font(.system(size: 16, weight: .semibold))
                    .foregroundColor(.white)
                    .opacity(isCompleted ? 0 : 1)
                Spacer()
            }
            .frame(width: buttonWidth)
            
            // Draggable thumb
            ZStack {
                Circle()
                    .fill(Color.white)
                    .frame(width: thumbSize, height: thumbSize)
                    .shadow(color: .black.opacity(0.2), radius: 5, x: 0, y: 2)
                
                Image(systemName: "chevron.right.2")
                    .font(.system(size: 20, weight: .bold))
                    .foregroundColor(.red)
            }
            .offset(x: offset + 5)
            .gesture(
                DragGesture()
                    .onChanged { value in
                        let translation = value.translation.width
                        let maxOffset = buttonWidth - thumbSize - 10
                        offset = min(max(0, translation), maxOffset)
                    }
                    .onEnded { value in
                        let maxOffset = buttonWidth - thumbSize - 10
                        
                        if offset > maxOffset * 0.8 {
                            // Complete the swipe
                            withAnimation(.spring()) {
                                offset = maxOffset
                                isCompleted = true
                            }
                            
                            // Trigger haptic feedback
                            let impact = UIImpactFeedbackGenerator(style: .medium)
                            impact.impactOccurred()
                            
                            // Call action after animation
                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                                action()
                            }
                        } else {
                            // Reset
                            withAnimation(.spring()) {
                                offset = 0
                            }
                        }
                    }
            )
        }
        .frame(width: buttonWidth, height: buttonHeight)
    }
}