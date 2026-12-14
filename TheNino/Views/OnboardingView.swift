import SwiftUI

struct Onboarding: View {
    @State var currentLine = 0
    @State private var viewModel: OnboardingViewModel = OnboardingViewModel()
    
    var body: some View {
        
        
        ZStack {
            Color.background
                .ignoresSafeArea()
            VStack {
                
                switch viewModel.currentStep.stage {
                case .introAda:
                    VStack(spacing: 94) {
                        ZStack(alignment: .bottom) {
                            
                            Image(viewModel.currentStep.imageName)
                                .resizable()
                                .scaledToFit()
                            
                            
                            SpeakCard(line: viewModel.currentStep.line)
                        }
                        
                        NavButtons(canGoBack: viewModel.canStepBackward, canGoForward: viewModel.canStepForward, onBack: {viewModel.previous()}, onNext: {viewModel.next()}, step: viewModel.currentLine)
                            .safeAreaPadding()
                    }
                    
                case .mapInfo:
                    VStack(spacing: 93) {
                        AdaCard(line: viewModel.currentStep.line)
                        ZStack(alignment: .bottomLeading) {
                            Image("brasil-info")
                            VStack(alignment: .leading) {
                                HStack{
                                    Rectangle()
                                        .frame(maxWidth: 50, maxHeight: 20)
                                        .foregroundStyle(Color.hotOrange)
                                    Text("USUALLY HOT")
                                        .font(.caption2)
                                        .foregroundStyle(.black)
                                    
                                }
                                HStack {
                                    Rectangle()
                                        .frame(maxWidth: 50, maxHeight: 20)
                                        .foregroundStyle(Color.coldBlue)
                                    Text("USUALLY RAINY")
                                        .font(.caption2)
                                        .foregroundStyle(.black)
                                }
                            }
                        }
                        
                        if viewModel.currentLine == viewModel.steps.count - 1 {
                            Button {
                                viewModel.didShowInfo = true
                            } label: {
                                Text("Go to map")
                                    .frame(maxWidth: .infinity)
                            }
                            .buttonStyle(.borderedProminent)
                            .controlSize(.large)
                        } else {
                            NavButtons(canGoBack: viewModel.canStepBackward, canGoForward: viewModel.canStepForward, onBack: {viewModel.previous()}, onNext: {viewModel.next()}, step: viewModel.currentLine)
                        }
                    }
                    .safeAreaPadding()
                    
                }
            }
            
        }
        
        
        
    }
}

#Preview {
    Onboarding()
}
