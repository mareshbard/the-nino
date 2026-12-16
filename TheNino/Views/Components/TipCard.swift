import SwiftUI

struct TipCard: View {
    var text: String
    var img: String
    var body: some View {
        HStack(spacing: 17) {
            Image(img)
                .resizable()
                .scaledToFit()
                                .frame(width: 60, height: 100)
            Text(text)
                .foregroundStyle(Color.black)
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.white, in: RoundedRectangle(cornerRadius: 13))
        .overlay (
            RoundedRectangle(cornerRadius: 13)
                .stroke(.black, lineWidth: 1)
        )
    }
}

#Preview {
    TipCard(text: "ss", img: "rr")
}
