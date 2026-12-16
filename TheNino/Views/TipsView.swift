import SwiftUI

struct TipsView: View {
    @AppStorage("canShowTips") var canShowTips: Bool  = false
    @AppStorage("endMinigame") var endMinigame: Bool  = false

    let tips: [Tip] = [
        Tip(
            text: "Apply sunscreen before leaving your house and reapply often",
            img: "sunscreen"
        ),
        Tip(
            text: "Don't forget to drink water and keep yourself hydrated",
            img: "bottle"
        ),
        Tip(
            text: "Wear a protective mask when wildfire smoke fills the air",
            img: "mask"
        ),
        
    ]
    var body: some View {
        ZStack {
            Color.background
                .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading) {
                    Text("Tips")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.black)
                    ForEach(tips) { tip in
                        TipCard(text: tip.text, img: tip.img)
                    }
                }
                .padding()
            }
            .scrollBounceBehavior(.basedOnSize)
            .safeAreaInset(edge: .bottom) {
                Button {
                    canShowTips = false
                    endMinigame = false
                } label: {
                    Text("Play again")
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
    TipsView()
}
