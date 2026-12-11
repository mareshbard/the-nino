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
            
                    Image("rounded-ada")
                        .resizable()
                        .frame(maxWidth: 60, maxHeight: 60)
                        .foregroundStyle(.white)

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
