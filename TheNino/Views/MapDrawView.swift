import SwiftUI

struct MapDrawView: View {


    @State private var showResult: Bool = false
    @State private var precisao: Int = 0
    @State var viewModel: MapViewModel = MapViewModel()
    @AppStorage("canShowTips") var canShowTips = false
    
    var body: some View {
    ZStack{
        Color.background
            .ignoresSafeArea()
        VStack(spacing: 16) {
            Text(viewModel.currentNews)
                .foregroundStyle(Color.black)
            ZStack(alignment: .bottomTrailing) {
                GeometryReader { geo in
                    
                    ZStack {
                        ForEach(Regiao.allCases) { regiao in
                            if let cgPath = viewModel.regioesPaths[regiao] {
                                Path(cgPath)
                                    .fill(corDaRegiao(regiao))
                                    .overlay(
                                        Path(cgPath)
                                            .stroke(Color.primary, lineWidth: 1)
                                        
                                    )
                            }
                        }
                        
                        Path { p in
                            guard let first = viewModel.pontosDesenhados.first else {return}
                            p.move(to: first)
                            for pt in viewModel.pontosDesenhados.dropFirst() {p.addLine(to: pt)}
                        }
                        .stroke(viewModel.currentColor, style: StrokeStyle(lineWidth: 10, lineCap: .round, lineJoin: .round))
                    }
                    .contentShape(Rectangle())
                    .gesture(DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if !viewModel.mostrarGabarito {
                                viewModel.pontosDesenhados.append(value.location)
                            }
                        }
                    )
                    
                    .onAppear {
                        viewModel.regioesPaths = BrasilSVGLoader.loadRegions(scaledTo: geo.size)
                    }
                }

                .sensoryFeedback(.impact(weight: .heavy, intensity: 1.0), trigger: viewModel.pontosDesenhados.count / 6) { antigo, novo in
                    novo > antigo
                }
                
                        HStack {
                            Button {
                                
                            } label: {
                                Image(systemName: "pencil")
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(viewModel.currentColor)
                            Button {
                                if viewModel.pontosDesenhados.count > 10 {
                                    viewModel.pontosDesenhados.removeSubrange(viewModel.pontosDesenhados.count - 10...viewModel.pontosDesenhados.count - 1)
                                } else {
                                    viewModel.pontosDesenhados.removeAll()
                                }
                            } label: {
                                Image(systemName: "arrow.uturn.backward")
                            }
                            .buttonStyle(.bordered)
                            .disabled(!(viewModel.pontosDesenhados.count > 1))
                            .tint(Color.darkBlue)
                        }
                        
                        .controlSize(.large)
                        .padding(.bottom, 104)
                
            }
                Button {
                    viewModel.precisao = viewModel.validarPrevisao()
                    viewModel.showResult = true
                } label: {
                    Text("Check")
                        .frame(maxWidth: .infinity)
                }
                .tint(Color.darkBlue)
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .disabled(!(viewModel.pontosDesenhados.count > 1))
            
        }
    }
        .onChange(of: viewModel.endgame) { endgame in
            if endgame {
                canShowTips = true
            }
            
        }
        .safeAreaPadding()
        .sheet(isPresented: $viewModel.showResult){
            ResultView(onNext: {viewModel.next()}, correctArea: viewModel.precisao, textResult: viewModel.currentResult)
                .presentationDetents([.height(379)])
                .presentationBackground(Color(.systemBackground))
        }
    }
    
    private func corDaRegiao(_ regiao: Regiao) -> Color {
        if viewModel.mostrarGabarito && regiao == viewModel.regiaoAlvo {
            return Color.hotOrange
        }
        return Color.greenEarth
    }
}

#Preview {
    MapDrawView()
}
