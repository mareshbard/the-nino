import SwiftUI

struct SpeakCard: View {
    var line: String
    
    var body: some View {
        
        VStack(alignment: .center, spacing: 0) {
            triangle()
                .frame(width: 32, height: 36)
                .foregroundStyle(Color("green-earth"))
                
                Text(line)
                    .foregroundStyle(.black)
                    .font(.subheadline)
                    .multilineTextAlignment(.center)
                    .fixedSize(horizontal: false, vertical: true)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 16)
                    .frame(maxWidth: .infinity, minHeight: 76)
                    .background(
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.greenEarth)
                    )
            }
        .padding(.horizontal)
        }
    }


#Preview {
    SpeakCard(line: "hello there jfjkfjsjsjkjksdfjsjkfjksfjdsjjdsjfjd")
}

