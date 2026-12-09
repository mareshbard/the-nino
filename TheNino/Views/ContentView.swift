import SwiftUI

struct ContentView: View {
    @State private var pontosDesenhados: [CGPoint] = []
    @State private var resultadoTexto: String = "Circule no mapa onde ocorre SECA SEVERA no El Niño"
    @State private var mostrarGabarito: Bool = false
    
    // Exemplo de área alvo (ex: coordenadas normalizadas do Nordeste no canvas)
    // Na versão final, substitua este retângulo/polígono pelo CGPath real do SVG do Nordeste
    let areaAlvoNordeste = CGRect(x: 210, y: 120, width: 120, height: 130)
    
    var body: some View {
        VStack(spacing: 20) {
            Text(resultadoTexto)
                .font(.headline)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            ZStack {
                // 1. Fundo representando o contorno do mapa do Brasil
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color.green.opacity(0.15))
                    .overlay(
                        Text("Mapa do Brasil (SVG)")
                            .foregroundStyle(.secondary)
                    )
                
                // 2. Gabarito visual (aparece apenas após testar a hipótese)
                if mostrarGabarito {
                    RoundedRectangle(cornerRadius: 16)
                        .fill(Color.orange.opacity(0.45))
                        .frame(width: areaAlvoNordeste.width, height: areaAlvoNordeste.height)
                        .position(x: areaAlvoNordeste.midX, y: areaAlvoNordeste.midY)
                        .transition(.opacity)
                }
                
                // 3. Traço desenhado pelo aluno
                Path { path in
                    guard let primeiro = pontosDesenhados.first else { return }
                    path.move(to: primeiro)
                    for ponto in pontosDesenhados.dropFirst() {
                        path.addLine(to: ponto)
                    }
                }
                .stroke(Color.orange, style: StrokeStyle(lineWidth: 30, lineCap: .round, lineJoin: .round))
            }
            .frame(width: 350, height: 420)
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { valor in
                        if !mostrarGabarito {
                            pontosDesenhados.append(valor.location)
                        }
                    }
            )
            
            HStack(spacing: 16) {
                Button("Limpar") {
                    pontosDesenhados.removeAll()
                    mostrarGabarito = false
                    resultadoTexto = "Circule no mapa onde ocorre SECA SEVERA no El Niño"
                }
                .buttonStyle(.bordered)
                
                Button("Testar Hipótese") {
                    avaliarDesenho()
                }
                .buttonStyle(.borderedProminent)
                .disabled(pontosDesenhados.isEmpty || mostrarGabarito)
            }
        }
    }
    
    private func avaliarDesenho() {
        guard !pontosDesenhados.isEmpty else { return }
        
        // Conta quantos pontos do traço caíram dentro da área alvo
        let acertos = pontosDesenhados.filter { areaAlvoNordeste.contains($0) }.count
        let precisao = Int((Double(acertos) / Double(pontosDesenhados.count)) * 100)
        
        withAnimation {
            mostrarGabarito = true
        }
        
        if precisao >= 65 {
            resultadoTexto = "Acertou (\(precisao)% na região)! O bloqueio atmosférico impede a chegada de umidade ao Nordeste e Norte."
        } else {
            resultadoTexto = "Precisão de \(precisao)%. Observe a mancha laranja: a seca se concentra mais ao Norte e Nordeste."
        }
    }
}

#Preview {
    ContentView()
}
