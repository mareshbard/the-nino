import SwiftUI

@main
struct The_Nin_oApp: App {
    @AppStorage("didShowInfo") var didShowInfo: Bool  = false
    @AppStorage("canShowTips") var canShowTips: Bool  = false
    @AppStorage("endMinigame") var endMinigame: Bool  = false

    var body: some Scene {
        WindowGroup {
            if endMinigame {
                TipsView()
            }
            else if canShowTips {
                FinalTalkView()
            } else if didShowInfo {
                MapDrawView()
            } else {
                Onboarding()
            }
        }
    }
}

