//
//  TipCard.swift
//  TheNino
//
//  Created by Leticia Gomes on 11/12/26.
//

import SwiftUI

struct TipCard: View {
    var body: some View {
        HStack(spacing: 17) {
            Image("sunscreen")
            Text("Apply sunscreen before leaving your house and constantly")
        }
        .padding()
        .overlay (
            
            RoundedRectangle(cornerRadius: 13)
                .stroke(.black, lineWidth: 1)
        )

        
    }
}

#Preview {
    TipCard()
}
