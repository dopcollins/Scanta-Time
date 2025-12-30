//
//  Gift.swift
//  Scan-ta-Time
//

import SwiftUI

enum Gift: String, CaseIterable, Identifiable {
    case coal = "Coal"
    case sock = "Sock"
    case ssd = "SSD"
    case speaker = "Speaker"
    case money = "Money"
    case macbook = "MacBook"
    case iphone = "iPhone"
    case applewatch = "Apple Watch"
    case love = "Love"
    
    var id: String { self.rawValue }
    
    var emoji: String {
        switch self {
        case .coal: return "🪨"
        case .sock: return "🧦"
        case .ssd: return "💾"
        case .speaker: return "🔊"
        case .money: return "💰"
        case .macbook: return "💻"
        case .iphone: return "📱"
        case .applewatch: return "⌚️"
        case .love: return "❤️"
        }
    }
    
    var displayName: String {
        return self.rawValue
    }
}

struct GiftItem: Identifiable {
    let id = UUID()
    let gift: Gift
    var position: CGPoint
    var isDropped: Bool = false
}
