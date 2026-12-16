import Foundation

enum StoryStage {
    case introAda
    case mapInfo
}

struct Step {
    var line: String
    var imageName: String
    var stage: StoryStage
    
    static let onboardingSteps: [Step] = [
        Step(line: "Hi! My name is Ada, I'm a meteorologist!", imageName: "happy-ada", stage: .introAda),
        Step(line: "El Niño refers to the abnormal warming of Pacific Ocean waters in the equatorial region.", imageName: "worried-ada", stage: .introAda),
        Step(line: "Can you help us discover the effects of El Niño in Brazil?", imageName: "happy-ada", stage: .introAda),
        Step(line: "This is the map where you should find your information.", imageName: "worried-ada", stage: .mapInfo),
        Step(line: "We lost our old records, we only have the titles of the events.", imageName: "worried-ada", stage: .mapInfo),
        Step(line: "Please, help us find out which place each event occurred here.", imageName: "worried-ada", stage: .mapInfo),
    ]
}


