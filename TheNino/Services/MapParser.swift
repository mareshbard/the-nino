import SwiftUI
import UIKit


enum Regiao: String, CaseIterable, Identifiable  {
    case nordeste = "Nordeste"
    case norte = "Norte"
    case centroOeste = "Cengtro-Oeste"
    case sudeste = "Sudeste"
    case sul = "Sul"
    
    var id: String {rawValue}
    
    var estadosIDs: Set<String> {
        switch self {
        case .norte: return ["BR-AC", "BR-AP", "BR-AM", "BR-PA", "BR-RO", "BR-RR", "BR-TO"]
        case .nordeste: return ["BR-AL", "BR-BA", "BR-CE", "BR-MA", "BR-PB", "BR-PE", "BR-PI", "BR-RN", "BR-SE"]
        case .centroOeste: return ["BR-DF", "BR-GO", "BR-MT", "BR-MS"]
        case .sudeste: return ["BR-ES", "BR-MG", "BR-RJ", "BR-SP"]
        case .sul: return ["BR-PR", "BR-RS", "BR-SC"]
        }
    }
}


class BrasilSVGLoader: NSObject, XMLParserDelegate {
    static let originalSize = CGSize(width: 612.51611, height: 639.04297)
    private var statePaths: [String: CGPath] = [:]
    
    static func loadRegions(scaledTo targetSize: CGSize) -> [Regiao: CGPath] {
        let loader = BrasilSVGLoader()
        guard let url = Bundle.main.url(forResource: "mapa", withExtension: "svg"),
              let parser = XMLParser(contentsOf: url) else {
            print("❌ ERRO: Arquivo brasil.svg não encontrado no Bundle!")
            return [:]
        }
        
        parser.delegate = loader
        parser.parse()
        
        let scale = min(targetSize.width / originalSize.width, targetSize.height / originalSize.height)
        let offsetX = (targetSize.width - originalSize.width * scale) / 2
        let offsetY = (targetSize.height - originalSize.height * scale) / 2
        var transform = CGAffineTransform(translationX: offsetX, y: offsetY).scaledBy(x: scale, y: scale)
        var result: [Regiao : CGPath] = [:]
        for regiao in Regiao.allCases {
            let combined = CGMutablePath()
            for id in regiao.estadosIDs {
                if let path = loader.statePaths[id], let scaled = path.copy(using: &transform) {
                    combined.addPath(scaled)
                }
            }
            result[regiao] = combined
        }
        return result
    }
    
    func parser(_ parser: XMLParser, didStartElement elementName: String, namespaceURI: String?, qualifiedName qName: String?, attributes attributeDict: [String : String] = [:]) {
        if elementName == "path", let id = attributeDict["id"], let d = attributeDict["d"] {
            statePaths[id] = parseSVGPathData(d)
        }
    }
    
    private func parseSVGPathData(_ d: String) -> CGPath {
        let path = CGMutablePath()
        let tokens = d.replacingOccurrences(of: ",", with: " ")
            .components(separatedBy: .whitespacesAndNewlines)
            .filter { !$0.isEmpty}
        
        var index = 0
        var current = CGPoint.zero
        var subpathStart = CGPoint.zero
        var command = ""
        
        while index < tokens.count {
            let token = tokens[index]
            if token == "m" || token == "M" || token == "L" || token == "l" || token == "z" || token == "Z" {
                command = token
                index += 1
                if command == "z" || command == "Z" {
                    path.closeSubpath()
                    current = subpathStart
                }
                continue
            }
            guard index + 1 < tokens.count, let dx = Double(tokens[index]), let dy = Double(tokens[index + 1]) else {
                index += 1
                continue
            }
            index += 2
            switch command  {
            case "m":
                current = CGPoint(x: current.x + dx, y: current.y + dy)
                subpathStart = current
                path.move(to: current)
                command = "l"
            case "M":
                current = CGPoint(x: dx, y: dy)
                subpathStart = current
                path.move(to: current)
                command = "L"
            case "l":
                current = CGPoint(x: current.x + dx, y: current.y + dy)
                path.addLine(to: current)
            case "L":
                current = CGPoint(x: dx, y: dy)
                path.addLine(to: current)
            default:
                break
            }
        }
        return path
    }
    
}
