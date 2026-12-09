import SwiftUI

struct NavButtons: View {
    var canGoBack: Bool
    var canGoForward: Bool
    let onBack: () -> Void
    let onNext: () -> Void
    
    var body: some View {

        
        HStack(alignment: .center) {
            Button(action: onBack) {
                Image(systemName: "chevron.backward")
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.darkBlue)
            .disabled(!canGoBack)
            .font(.title2)
            .controlSize(.large)
            .bold()
            Spacer()
            
            Button(action: onNext) {
                Image(systemName: "chevron.forward")
            }
            .buttonStyle(.borderedProminent)
            .tint(Color.darkBlue)
            .disabled(!canGoForward)
            .font(.title2)
            .controlSize(.large)
            .bold()
        }
    }
}

