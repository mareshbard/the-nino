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
    
 
    var currentIndex = 0
    var currentNews: String {
        return gamePhases[currentIndex].description
    }
    var regiaoAlvo: Regiao {
        return gamePhases[currentIndex].targetRegions
    }
    var currentColor: Color {
        return gamePhases[currentIndex].color
    }
    
    var currentResult: String {
        return gamePhases[currentIndex].explanation
    }
    
    func validarPrevisao() -> Int {
        guard let targetPath = regioesPaths[regiaoAlvo], !pontosDesenhados.isEmpty else { return 0 }
        
        // 1. PUREZA: quantos pontos desenhados estão dentro da região alvo
        let pontosDentro = pontosDesenhados.filter { targetPath.contains($0, using: .evenOdd) }.count
        let pureza = Double(pontosDentro) / Double(pontosDesenhados.count)
        
        // 2. COBERTURA: grade mais fina e raio de alcance menor
        let box = targetPath.boundingBoxOfPath
        let passo: CGFloat = 10.0       // Grade mais densa (era 14.0)
        let raioPincel: CGFloat = 12.0  // Raio menor para exigir preenchimento real (era 22.0)
        
        var totalPontosRegiao = 0
        var pontosCobertos = 0
        
        var x = box.minX
        while x <= box.maxX {
            var y = box.minY
            while y <= box.maxY {
                let pontoGrade = CGPoint(x: x, y: y)
                if targetPath.contains(pontoGrade, using: .evenOdd) {
                    totalPontosRegiao += 1
                    let foiPintado = pontosDesenhados.contains { pt in
                        hypot(pt.x - pontoGrade.x, pt.y - pontoGrade.y) <= raioPincel
                    }
                    if foiPintado {
                        pontosCobertos += 1
                    }
                }
                y += passo
            }
            x += passo
        }
        
        let cobertura = totalPontosRegiao > 0 ? Double(pontosCobertos) / Double(totalPontosRegiao) : 0
        
        // Exige cobrir ~85% da região para atingir 100% (era 0.65)
        let coberturaAjustada = min(1.0, cobertura / 0.85)
        let notaFinal = Int((coberturaAjustada * pureza) * 100)
        
        withAnimation {
            mostrarGabarito = true
        }
 
        return notaFinal
    }


    func next() {
        mostrarGabarito = false
        showResult = false
        if currentIndex < gamePhases.count - 1 {
            currentIndex += 1
        } else if currentIndex == gamePhases.count - 1 {
            endgame = true
        }
        pontosDesenhados = []
        
    }
}
