import Foundation
import Observation
import SwiftUI

@MainActor
@Observable

final class OnboardingViewModel {

    var steps: [Step]
    var shouldGoToInfo: Bool = false
    var currentLine: Int = 0
    var didShowInfo: Bool {
        get {UserDefaults.standard.bool(forKey: "didShowView")}
        set{UserDefaults.standard.set(newValue, forKey: "didShowInfo")}
    }
    var canStepForward: Bool {
        return currentLine < steps.count - 1
    }
    var canStepBackward: Bool {
        return currentLine > 0
    }
    var currentStep: Step {
        return steps[currentLine]
    }
    
    func next() {
        
        if currentLine >= 1 {
            shouldGoToInfo = true
        }
        if currentLine == steps.count - 1 {
            didShowInfo = true
        }
        currentLine+=1
    }
    
    func previous() {
        currentLine-=1
    }
    
    init(steps: [Step]? = nil, currentLine: Int = 0) {
        self.steps = steps ?? Step.onboardingSteps
        self.currentLine = currentLine
    }
}

