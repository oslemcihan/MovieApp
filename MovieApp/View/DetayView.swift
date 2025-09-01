//
//  DetayView.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 1.09.2025.
//

import SwiftUI

struct DetayView: View {
    let imdbId: String
    @ObservedObject var filmDetayViewModel = FilmDetayViewModel()
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                OzelImage(url: filmDetayViewModel.filmDetayi?.poster ?? "")
                    .frame(width: UIScreen.main.bounds.width * 0.7,
                           height: UIScreen.main.bounds.height * 0.4)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
                    .shadow(radius: 8)
                    .padding(.top)
                Text(filmDetayViewModel.filmDetayi?.title ?? "Film Başlığı")
                    .font(.title)
                    .bold()
                    .multilineTextAlignment(.center)
                    .padding(.horizontal)
                Text(filmDetayViewModel.filmDetayi?.plot ?? "Film Plotu Gösterilecek")
                    .font(.body)
                    .multilineTextAlignment(.leading)
                    .foregroundStyle(.secondary)
                    .padding(.horizontal)
                VStack(alignment: .leading, spacing: 12) {
                    InfoRow(label: "Director", value: filmDetayViewModel.filmDetayi?.director ?? "Bilinmiyor")
                    InfoRow(label: "Writer", value: filmDetayViewModel.filmDetayi?.writer ?? "Bilinmiyor")
                    InfoRow(label: "Awards", value: filmDetayViewModel.filmDetayi?.awards ?? "Bilgi Yok")
                }
                .padding()
                .background(.ultraThinMaterial)
                .cornerRadius(16)
                .padding(.horizontal)
            }
        }
        .onAppear {
            filmDetayViewModel.filmDetayiAl(imdbId: imdbId)
        }
    }
}

struct InfoRow: View {
    let label: String
    let value: String
    
    var body: some View {
        HStack(alignment: .top) {
            Text(label + ":")
                .font(.subheadline)
                .bold()
            Text(value)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
    }
}
