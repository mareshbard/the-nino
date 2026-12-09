//
//  InfoView.swift
//  TheNino
//
//  Created by Leticia Gomes on 08/12/26.
//

import SwiftUI

struct InfoView: View {
    @State var viewModel: OnboardingViewModel = OnboardingViewModel()
    
    var body: some View {
        
            VStack(spacing: 93) {
                AdaCard(line: viewModel.currentStep.line)
                ZStack(alignment: .leading) {
                    Image("brasil-info")
                    VStack(alignment: .leading) {
                        HStack{
                            Rectangle()
                                .frame(maxWidth: 50, maxHeight: 20)
                            Text("USUALLY HOT")
                                .font(.caption2)
                            
                        }
                        HStack {
                            Rectangle()
                                .frame(maxWidth: 50, maxHeight: 20)
                            Text("USUALLY RAINY")
                                .font(.caption2)
                        }
                    }
                }
                
                NavButtons(canGoBack: viewModel.canStepBackward, canGoForward: viewModel.canStepForward, onBack: {viewModel.previous()}, onNext: {viewModel.next()})
            }
            .safeAreaPadding()
        }
    }


#Preview {
    InfoView()
}
