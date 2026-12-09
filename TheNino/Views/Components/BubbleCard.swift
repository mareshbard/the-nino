//
//  SpeakCard.swift
//  The Niño
//
//  Created by Leticia Gomes on 07/12/26.
//

import SwiftUI

struct SpeakCard: View {
    var line: String
    
    var body: some View {
        
        VStack(alignment: .center, spacing: 0) {
            triangle()
                .frame(width: 32, height: 36)
                .foregroundStyle(Color("green-earth"))
            
            ZStack(alignment: .center) {
                Rectangle()
                    .foregroundStyle(Color("green-earth"))
                    .frame(width: 375, height: 76)
                    .cornerRadius(12)
                
                Text(line)
                    .foregroundStyle(.black)
                    .font(.subheadline)
                    .frame(width: 375, height: 76) // TODO: Deixar dinamico
            }
        }
    }
}

#Preview {
    SpeakCard(line: "hello there")
}
