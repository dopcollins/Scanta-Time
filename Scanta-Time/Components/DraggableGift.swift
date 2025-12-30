

//
//  DraggableGift.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

struct DraggableGift: View {
    let giftItem: GiftItem
    let onDrop: (Gift, CGPoint) -> Void
    
    @State private var isDragging = false
    @State private var dragLocation: CGPoint = .zero
    @State private var floatingOffset: CGFloat = 0
    
    var body: some View {
        Text(giftItem.gift.emoji)
            .font(.system(size: 60))
            .offset(y: floatingOffset)
            .scaleEffect(isDragging ? 1.2 : 1.0)
            .opacity(giftItem.isDropped ? 0.3 : 1.0)
            .animation(.spring(response: 0.3, dampingFraction: 0.6), value: isDragging)
            .animation(.easeInOut(duration: 0.3), value: giftItem.isDropped)
            .highPriorityGesture(
                DragGesture(minimumDistance: 0, coordinateSpace: .global)
                    .onChanged { value in
                        guard !giftItem.isDropped else { return }

                        if !isDragging {
                            isDragging = true
                            DraggingGiftManager.shared.currentGift = giftItem.gift
                            DraggingGiftManager.shared.isDragging = true
                        }

                        dragLocation = value.location
                        DraggingGiftManager.shared.dragLocation = value.location
                    }
                    .onEnded { _ in
                        let finalLocation = DraggingGiftManager.shared.dragLocation
                        let droppedGift = giftItem.gift

                        isDragging = false
                        DraggingGiftManager.shared.isDragging = false

                        onDrop(giftItem.gift, finalLocation)

                        // Clear current gift with safety check
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                            if DraggingGiftManager.shared.currentGift == droppedGift {
                                DraggingGiftManager.shared.currentGift = nil
                            }
                        }
                    }
            )
            .allowsHitTesting(!giftItem.isDropped)
            .onAppear {
                startFloatingAnimation()
            }
            .onChange(of: isDragging) { newValue in
                DraggingGiftManager.shared.isDragging = newValue

                if newValue {
                    DraggingGiftManager.shared.currentGift = giftItem.gift
                } else {
                    // Delay cleanup so drop logic can run
                    let droppedGift = giftItem.gift
                    DispatchQueue.main.asyncAfter(deadline: .now() + 0.05) {
                        if DraggingGiftManager.shared.currentGift == droppedGift {
                            DraggingGiftManager.shared.currentGift = nil
                        }
                    }
                }
            }
            .onChange(of: dragLocation) { newLocation in
                if isDragging {
                    DraggingGiftManager.shared.dragLocation = newLocation
                }
            }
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

// Singleton to manage dragging state
class DraggingGiftManager: ObservableObject {
    static let shared = DraggingGiftManager()
    
    @Published var isDragging: Bool = false
    @Published var currentGift: Gift?
    @Published var dragLocation: CGPoint = .zero
    
    private init() {}
}
