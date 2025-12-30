//
//  AppPage.swift
//  Scanta-Time
//
//  Created by Collins Roy on 30/12/25.
//


//
//  AppFlowViewModel.swift
//  Scan-ta-Time
//

import SwiftUI
import Combine

enum AppPage {
    case swipeToStart
    case scanIntro
    case arScan
    case detectingAge
    case giftDrop
    
}

class AppFlowViewModel: ObservableObject {
    @Published var currentPage: AppPage = .swipeToStart
    @Published var scanResult: ScanResult?
    
    func navigateTo(_ page: AppPage) {
        withAnimation {
            currentPage = page
        }
    }
    
    func startNewScan() {
        scanResult = nil
        navigateTo(.scanIntro)
    }
    
    func completeScan(result: ScanResult) {
        scanResult = result
        navigateTo(.detectingAge)
    }
    
    func showGifts() {
        navigateTo(.giftDrop)
    }
    
    func resetApp() {
        scanResult = nil
        navigateTo(.swipeToStart)
    }
}
