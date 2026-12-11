import SwiftUI

struct MapDrawView: View {
    @State private var regioesPaths: [Regiao: CGPath] = [:]
    @State private var pontosDesenhados: [CGPoint] = []
    @State private var mostrarGabarito = false
    @State private var feedback = "Seca severa"
    @State private var showResult: Bool = false
    @State private var precisao: Int = 0
    let regiaoAlvo: Regiao = .nordeste
    var body: some View {
        VStack(spacing: 16) {
            Text(feedback)
            
            ZStack(alignment: .bottomTrailing) {
                GeometryReader { geo in
                    
                    ZStack {
                        ForEach(Regiao.allCases) { regiao in
                            if let cgPath = regioesPaths[regiao] {
                                Path(cgPath)
                                    .fill(corDaRegiao(regiao))
                                    .overlay(
                                        Path(cgPath)
                                            .stroke(Color.primary, lineWidth: 1)
                                        
                                    )
                            }
                        }
                        
                        Path { p in
                            guard let first = pontosDesenhados.first else {return}
                            p.move(to: first)
                            for pt in pontosDesenhados.dropFirst() {p.addLine(to: pt)}
                        }
                        .stroke(Color.hotOrange, style: StrokeStyle(lineWidth: 10, lineCap: .round, lineJoin: .round))
                    }
                    .contentShape(Rectangle())
                    .gesture(DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if !mostrarGabarito {
                                pontosDesenhados.append(value.location)
                            }
                        }
                    )
                    
                    .onAppear {
                        regioesPaths = BrasilSVGLoader.loadRegions(scaledTo: geo.size)
                    }
                }

                .sensoryFeedback(.impact(weight: .heavy, intensity: 1.0), trigger: pontosDesenhados.count / 6) { antigo, novo in
                    novo > antigo
                }
                
                        HStack {
                            Button {
                                
                            } label: {
                                Image(systemName: "pencil")
                            }
                            .buttonStyle(.borderedProminent)
                            Button {
                                if pontosDesenhados.count > 10 {
                                    pontosDesenhados.removeSubrange(pontosDesenhados.count - 10...pontosDesenhados.count - 1)
                                } else {
                                    pontosDesenhados.removeAll()
                                }
                            } label: {
                                Image(systemName: "arrow.uturn.backward")
                            }
                            .buttonStyle(.bordered)
                            .disabled(!(pontosDesenhados.count > 1))
                        }
                        .tint(Color.darkBlue)
                        .controlSize(.large)
                        .padding(.bottom, 104)
                
            }
                Button {
                    precisao = validarPrevisao()
                    showResult = true
                } label: {
                    Text("Check")
                        .frame(maxWidth: .infinity)
                }
                .tint(Color.darkBlue)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(!(pontosDesenhados.count > 1))
            
        }
        .safeAreaPadding()
        .sheet(isPresented: $showResult){
            ResultView(correctArea: precisao)
                .presentationDetents([.height(379)])
                .presentationBackground(Color(.systemBackground))
        }
    }
    
    private func corDaRegiao(_ regiao: Regiao) -> Color {
        if mostrarGabarito && regiao == regiaoAlvo {
            return Color.hotOrange
        }
        return Color.greenEarth
    }
    private func validarPrevisao() ->  Int {
        guard let targetPath = regioesPaths[regiaoAlvo], !pontosDesenhados.isEmpty else {return -1}
        let acertos = pontosDesenhados.filter {targetPath.contains($0)}.count
        let precisao = Int((Double(acertos) / Double(pontosDesenhados.count)) * 100)
        
        withAnimation {
            mostrarGabarito = true
        }
        if precisao >= 60 {
            feedback = "Acertou (\(precisao)%)"
        } else {
            feedback = "Você atingiu \(precisao)% da área."
        }
        return precisao
    }
}

#Preview {
    MapDrawView()
}
