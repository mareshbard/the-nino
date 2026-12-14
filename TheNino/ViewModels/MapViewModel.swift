import Foundation
import SwiftUI

@Observable
final class MapViewModel {
    
    var regioesPaths: [Regiao: CGPath] = [:]
    var pontosDesenhados: [CGPoint] = []
    var mostrarGabarito = false
    var showResult: Bool = false
    var precisao: Int = 0
    var endgame: Bool = false
    
    let news: [(text: String, regiao: Regiao)] = [
        (text: "Hot and dry weather, below-average rainfall", regiao: Regiao.nordeste),
        (text: "Increased risk of forest fires due to drought", regiao: Regiao.norte),
        (text: "Floods, inundations, and heavy rains", regiao: Regiao.sul),
    ]
    var currentIndex = 0
    var currentNews: String {
        return news[currentIndex].text
    }
    var regiaoAlvo: Regiao {
        return news[currentIndex].regiao
    }
    
    
    func validarPrevisao() ->  Int {
        guard let targetPath = regioesPaths[regiaoAlvo], !pontosDesenhados.isEmpty else {return -1}
        let acertos = pontosDesenhados.filter {targetPath.contains($0)}.count
        let precisao = Int((Double(acertos) / Double(pontosDesenhados.count)) * 100)
        mostrarGabarito = true
        
        return precisao
    }
    
    func next() {
        mostrarGabarito = false
        showResult = false
        if currentIndex < news.count - 1 {
            currentIndex += 1
        } else if currentIndex == news.count - 1 {
            endgame = true
        }
        pontosDesenhados = []
        
    }
}
