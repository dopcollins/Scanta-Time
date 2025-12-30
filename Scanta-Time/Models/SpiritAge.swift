//
//  SpiritAge.swift
//  Scan-ta-Time
//

import Foundation

enum SpiritAge: String, CaseIterable {
    case grinch = "The Grinch"
    case skeptic = "Holiday Skeptic"
    case jolly = "Jolly Good Fellow"
    case cindyLou = "Cindy Lou Who"
    
    var smileRange: ClosedRange<Float> {
        switch self {
        case .grinch: return 0...0.25
        case .skeptic: return 0.26...0.50
        case .jolly: return 0.51...0.75
        case .cindyLou: return 0.76...1.0
        }
    }
    
    var maxGifts: Int {
        switch self {
        case .grinch: return 1
        case .skeptic: return 1
        case .jolly: return 1
        case .cindyLou: return 2
        }
    }
    
    var availableGifts: [Gift] {
        switch self {
        case .grinch: return [.coal]
        case .skeptic: return [.sock]
        case .jolly: return [.ssd, .speaker, .money]
        case .cindyLou: return [.money, .macbook, .iphone, .applewatch, .love]
        }
    }
    
    var message: String {
        switch self {
        case .grinch:
            return "Bah Humbug! Your heart needs some warming... 💚"
        case .skeptic:
            return "Getting there! A little holiday cheer goes a long way 🎄"
        case .jolly:
            return "Ho Ho Ho! Now that's the Christmas spirit! 🎅"
        case .cindyLou:
            return "Pure Christmas Magic! Santa is IMPRESSED! ✨🎁"
        }
    }
    
    var color: String {
        switch self {
        case .grinch: return "green"
        case .skeptic: return "orange"
        case .jolly: return "red"
        case .cindyLou: return "gold"
        }
    }
    
    static func from(smilePercentage: Float) -> SpiritAge {
        for age in SpiritAge.allCases {
            if age.smileRange.contains(smilePercentage) {
                return age
            }
        }
        return .grinch
    }
}
