import Foundation
import SwiftUI

struct GamePhase : Identifiable {
    let id: Int
    let title: String
    let description: String
    let targetRegions: Regiao
    let explanation: String
    let color: Color
}

let gamePhases: [GamePhase] = [
    GamePhase(
        id: 1,
        title: "Severe Drought",
        description: "Reservoirs drop below 20%, causing water shortages and crop loss.",
        targetRegions: .nordeste,
        explanation: "El Niño shifts rain clouds toward the Pacific and creates a high-pressure atmospheric block over Northeast Brazil, drastically reducing rainfall.",
        color: Color.hotOrange
    ),
    GamePhase(
        id: 2,
        title: "Torrential Floods",
        description: "Stalled cold fronts trigger heavy storms, floods, and landslides.",
        targetRegions: .sul,
        explanation: "A stronger subtropical jet stream stalls cold fronts over Southern Brazil, concentrating extreme and continuous rainfall.",
        color: Color.coldBlue
    ),
    GamePhase(
        id: 3,
        title: "Wildfire Smoke",
        description: "Historic river lows isolate towns while forest smoke fills the air.",
        targetRegions: .norte,
        explanation: "Changes in the Walker Circulation suppress moisture over the Amazon, drying rivers and fueling forest fires.",
        color: Color.hotOrange
    ),
    GamePhase(
        id: 4,
        title: "Urban Heatwaves",
        description: "Extreme heat spikes strain power grids and cause heat exhaustion.",
        targetRegions: .sudeste,
        explanation: "Hot, dry air masses stall over Southeast Brazil, blocking cold fronts and amplifying urban heat islands.",
        color: Color.yellow
    ),
    GamePhase(
        id: 5,
        title: "Savanna Fires",
        description: "Dry winds and record heat spark wildfires across wetlands and farms.",
        targetRegions: .centroOeste,
        explanation: "Delayed seasonal rains leave the Pantanal and Cerrado parched, increasing wildfire risk and stressing agriculture.",
        color: Color.yellow
    )
]
