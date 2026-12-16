import SwiftUI

struct Onboarding: View {
    @State var currentLine = 0
    @State private var viewModel: OnboardingViewModel = OnboardingViewModel()
    
    
    
    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()

            ScrollView {
                VStack {
                    switch viewModel.currentStep.stage {
                    case .introAda:
                        ZStack(alignment: .bottom) {
                            Image(viewModel.currentStep.imageName)
                                .resizable()
                                .scaledToFit()

                            SpeakCard(line: viewModel.currentStep.line)
                        }

                    case .mapInfo:
                        VStack(spacing: 40) {
                            AdaCard(line: viewModel.currentStep.line)

                            ZStack(alignment: .bottomLeading) {
                                Image("brasil-info")
                                VStack(alignment: .leading) {
                                    HStack {
                                        Rectangle()
                                            .frame(width: 44, height: 18)
                                            .foregroundStyle(Color.hotOrange)
                                        Text("Severe Drought & Fires")
                                            .font(.caption2)
                                            .foregroundStyle(.black)
                                    }
                                    HStack {
                                        Rectangle()
                                            .frame(width: 44, height: 18)
                                            .foregroundStyle(Color.yellow)
                                        Text("Severe Heatwaves")
                                            .font(.caption2)
                                            .foregroundStyle(.black)
                                    }
                                    HStack {
                                        Rectangle()
                                            .frame(width: 44, height: 18)
                                            .foregroundStyle(Color.coldBlue)
                                        Text("Heavy Rain & Floods")
                                            .font(.caption2)
                                            .foregroundStyle(.black)
                                    }
                                }
                                .padding(.bottom, 76)
                                .frame(maxWidth: 150)
                            }
                            
                            }
                        .padding(.horizontal)
                        }
                       
                    }
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .safeAreaInset(edge: .bottom) {
                Group {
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
                        NavButtons(
                            canGoBack: viewModel.canStepBackward,
                            canGoForward: viewModel.canStepForward,
                            onBack: { viewModel.previous() },
                            onNext: { viewModel.next() },
                            step: viewModel.currentLine
                        )
                    }
                }
                .padding()
            }
        }
    }
 

#Preview {
    Onboarding()
}
