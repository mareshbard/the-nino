//
//  The_Nin_oApp.swift
//  The Niño
//
//  Created by Leticia Gomes on 02/12/26.
//

import SwiftUI

@main
struct The_Nin_oApp: App {
    @AppStorage("didShowInfo") var didShowInfo: Bool  = false
    @AppStorage("canShowTips") var canShowTips: Bool  = false
    var body: some Scene {
        WindowGroup {
            if canShowTips {
                TipCard()
            } else if didShowInfo {
                MapDrawView()
            } else {
                Onboarding()
            }
        }
    }
}

