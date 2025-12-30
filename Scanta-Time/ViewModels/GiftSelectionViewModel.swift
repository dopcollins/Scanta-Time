//
//  GiftSelectionViewModel.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

class GiftSelectionViewModel: ObservableObject {
    @Published var giftItems: [GiftItem] = []
    @Published var selectedGifts: [Gift] = []
    @Published var canProceed: Bool = false
    
    var spiritAge: SpiritAge
    
    init(spiritAge: SpiritAge) {
        self.spiritAge = spiritAge
        setupGifts()
    }
    
    private func setupGifts() {
        let availableGifts = spiritAge.availableGifts
        
        // Create gift items with random positions
        giftItems = availableGifts.enumerated().map { index, gift in
            let x = CGFloat.random(in: 50...300)
            let y = CGFloat.random(in: 100...400)
            return GiftItem(gift: gift, position: CGPoint(x: x, y: y))
        }
        
        // Auto-select for Grinch and Skeptic (only 1 gift)
        if spiritAge == .grinch || spiritAge == .skeptic {
            selectedGifts = [availableGifts.first!]
            canProceed = true
        }
    }
    
    func selectGift(_ gift: Gift) {
        guard !selectedGifts.contains(gift) else { return }
        
        // Check if we can add more gifts
        if selectedGifts.count < spiritAge.maxGifts {
            selectedGifts.append(gift)
            updateGiftItemDropped(gift: gift, dropped: true)
            checkCanProceed()
        }
    }
    
    func deselectGift(_ gift: Gift) {
        selectedGifts.removeAll { $0 == gift }
        updateGiftItemDropped(gift: gift, dropped: false)
        checkCanProceed()
    }
    
    private func updateGiftItemDropped(gift: Gift, dropped: Bool) {
        if let index = giftItems.firstIndex(where: { $0.gift == gift }) {
            giftItems[index].isDropped = dropped
        }
    }
    
    private func checkCanProceed() {
        canProceed = selectedGifts.count == spiritAge.maxGifts
    }
    
    func resetSelection() {
        selectedGifts.removeAll()
        setupGifts()
        canProceed = false
    }
}
