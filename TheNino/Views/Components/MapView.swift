import SwiftUI

struct MapView: View {
    
    var body: some View {
        MapDrawView()
            .safeAreaPadding()
    }
}

#Preview {
    MapView()
}
