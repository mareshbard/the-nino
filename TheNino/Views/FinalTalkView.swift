import SwiftUI

struct FinalTalkView: View {
    @AppStorage("endMinigame") var endMinigame: Bool  = false

    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()

            ScrollView {
                ZStack(alignment: .bottom) {
                    Image("worried-ada")
                        .resizable()
                        .scaledToFit()

                    SpeakCard(line: "The hot weather can cause health problems. Lets see how to manage these effects.")
                }
            }
            .scrollBounceBehavior(.basedOnSize)
            .safeAreaInset(edge: .bottom) {
                Button {
                    endMinigame = true
                } label: {
                    Text("Discover")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.borderedProminent)
                .controlSize(.large)
                .padding()
            }
        }
    }
}

#Preview {
    FinalTalkView()
}
