//
//  AdaCard.swift
//  TheNino
//
//  Created by Leticia Gomes on 08/12/26.
//

import SwiftUI

struct AdaCard: View {
    var line: String
    var body: some View {
        ZStack {
//            Rectangle()
            

            ZStack {
                HStack(alignment: .center) {
            
                    Image("ada-card")
                        .frame(maxWidth: 50, maxHeight: 50)
                        .foregroundStyle(.white)
                        .scaledToFill()
                        .clipShape(Circle())
                    Spacer()
                    Text(line)
                        .foregroundStyle(.black)
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.greenEarth)
                .cornerRadius(12)
                
                
                    
            }
            
           
            
        }
    }
}

#Preview {
    AdaCard(line: "helppp")
}
