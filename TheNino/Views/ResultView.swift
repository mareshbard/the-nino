import SwiftUI

struct ResultView: View {
    @Environment(\.dismiss) private var dismiss
    var onNext: () -> Void
    var correctArea: Int
    var status: Bool {
        return correctArea >= 60
    }
    var textResult: String
    var body: some View {
        ScrollView {
            VStack(spacing: 34) {
                HStack {
                    VStack {
                        Text("\(correctArea)%")
                            .font(.title)
                        Text("correct area")
                    }
                    .foregroundStyle(status ? Color.greenEarth : Color.hotOrange)
                    Spacer()
                    Text(status ? "APPROVED" : "ALMOST")
                        .foregroundStyle(.black)
                        .padding(.horizontal)
                        .padding(.vertical, 5)
                        .background(status ? Color.greenEarth : Color.hotOrange.opacity(0.7))
                        .cornerRadius(12)
                        .font(.footnote)
                }
                Text(textResult)
            }
            .padding()
        }
        .scrollBounceBehavior(.basedOnSize)
        .safeAreaInset(edge: .bottom) {
            Button {
                onNext()
                dismiss()
            } label: {
                Text("Continue")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
            .padding()
        }
    }
        
}

#Preview {
//    ResultView(correctArea: 63)
}
