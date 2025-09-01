//
//  OzelImage.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 1.09.2025.
//

import SwiftUI

struct OzelImage: View {
    let url: String
    @ObservedObject private var imageDownloaderClient = ImageDownloaderClient()
    @State private var isLoaded = false
    
    init(url: String) {
        self.url = url
        self.imageDownloaderClient.gorselIndir(url: self.url)
    }
    
    var body: some View {
        Group {
            if let data = imageDownloaderClient.indirilenGorsel,
               let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .scaledToFill()
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .shadow(radius: 6)
                    .opacity(isLoaded ? 1 : 0)
                    .animation(.easeIn(duration: 0.3), value: isLoaded)
                    .onAppear {
                        isLoaded = true
                    }
            } else {
                ZStack {
                    // Placeholder
                    Image("placeholder")
                        .resizable()
                        .scaledToFill()
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .opacity(0.6)
                    
                    ProgressView()
                        .progressViewStyle(CircularProgressViewStyle(tint: .gray))
                }
                .shadow(radius: 4)
            }
        }
    }
}

#Preview {
    OzelImage(
        url: "https://m.media-amazon.com/images/M/MV5BMTg5MjcxODAwMV5BMl5BanBnXkFtZTcwMTk4OTMwMg@@._V1_SX300.jpg"
    )
    .frame(width: 150, height: 220)
}
