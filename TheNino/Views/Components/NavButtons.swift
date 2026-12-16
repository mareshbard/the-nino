import SwiftUI

struct NavButtons: View {
    var canGoBack: Bool
    var canGoForward: Bool
    let onBack: () -> Void
    let onNext: () -> Void
    var step: Int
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
            HStack {
                ForEach(0...5, id: \.self) { num in
                    Circle()
                        .frame(maxWidth: 7, maxHeight: 7)
                        .foregroundStyle(step == num ? Color.darkBlue : Color.coldBlue.opacity(0.6))
                }
               
            }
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
        .frame(alignment: .bottom)
    }
}

