//
//  ContentView.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//

//
//  ContentView.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

struct ContentView: View {
    @StateObject private var appFlowVM = AppFlowViewModel()
    
    var body: some View {
        ZStack {
            switch appFlowVM.currentPage {
            case .swipeToStart:
                SwipeToStartView()
                    .transition(.opacity)
                
            case .scanIntro:
                ScanIntroView()
                    .transition(.move(edge: .trailing))
                
            case .arScan:
                ARScanView()
                    .transition(.move(edge: .trailing))
                
            case .detectingAge:
                DetectingAgeView()
                    .transition(.scale)
                
            case .giftDrop:
                GiftDropView()
                    .transition(.move(edge: .bottom))
            }
        }
        .environmentObject(appFlowVM)
    }
}

#Preview {
    ContentView()
}
