import SwiftUI

struct ResultView: View {
    @Environment(\.dismiss) private var dismiss
    var onNext: () -> Void
    var correctArea: Int
    var status: Bool {
        return correctArea >= 60
    }
    
    var body: some View {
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
                    .padding(.horizontal)
                    .padding(.vertical, 5)
                    .background(status ? Color.greenEarth : Color.hotOrange.opacity(0.7))
                    .cornerRadius(12)
                    .font(.footnote)
            }
            Text("O Pacífico mais quente altera a circulação da atmosfera. Em partes do Norte e do Nordeste, isso pode reduzir a chuva. Com menos chuva, rios e reservatórios recebem menos água.")
            Button {
                
                onNext()
                dismiss()
                
            } label: {
                Text("Finish")
                    .frame(maxWidth: .infinity)
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .safeAreaPadding()
    }
        
}

#Preview {
//    ResultView(correctArea: 63)
}
