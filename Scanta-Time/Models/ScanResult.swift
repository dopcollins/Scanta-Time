//
//  ScanResult.swift
//  Scan-ta-Time
//

//import Foundation
//
//struct ScanResult: Identifiable {
//    let id = UUID()
//    let smilePercentage: Float
//    let spiritAge: SpiritAge
//    let timestamp: Date
//    
//    init(smilePercentage: Float) {
//        self.smilePercentage = smilePercentage
//        self.spiritAge = SpiritAge.from(smilePercentage: smilePercentage)
//        self.timestamp = Date()
//    }
//}

//
//  ScanResult.swift
//  Scan-ta-Time
//

import Foundation

struct ScanResult: Identifiable, Equatable {
    let id = UUID()
    let smilePercentage: Float
    let spiritAge: SpiritAge
    let timestamp: Date
    
    init(smilePercentage: Float) {
        self.smilePercentage = smilePercentage
        self.spiritAge = SpiritAge.from(smilePercentage: smilePercentage)
        self.timestamp = Date()
    }
    
    static func == (lhs: ScanResult, rhs: ScanResult) -> Bool {
        return lhs.id == rhs.id
    }
}
