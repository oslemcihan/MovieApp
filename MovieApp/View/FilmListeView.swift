//
//  FilmListeView.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 29.08.2025.
//

import SwiftUI

struct FilmListeView: View {
    @ObservedObject var filmListeViewModel: FilmListeViewModel
    @State private var aranacakFilm = ""
    
    init() {
        self.filmListeViewModel = FilmListeViewModel()
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Search for movies...", text: $aranacakFilm, onCommit: {
                    filmListeViewModel.FilmAramasiYap(
                        filmIsmi: aranacakFilm
                            .trimmingCharacters(in: .whitespacesAndNewlines)
                            .addingPercentEncoding(withAllowedCharacters: .urlHostAllowed)
                        ?? aranacakFilm   //Burada trimming boşlukları çıkarmamızı sağladı, addinPrecent ise bize bu çıkarılan halini url haline çevirmemize yardımcı oldu, eğer ki bu hali çalışmaz ise de aranacakFilmin normal halini denememize olanak sağladı
                    )
                })
                .padding(12)
                .background(.ultraThinMaterial)
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Film List
                List(filmListeViewModel.filmler, id: \.imbdId) { film in
                    NavigationLink(destination: DetayView(imdbId: film.imbdId)) {
                        HStack(spacing: 16) {
                            OzelImage(url: film.poster)
                                .frame(width: 80, height: 120)
                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                .shadow(radius: 4)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text(film.title)
                                    .font(.headline)
                                    .foregroundStyle(.primary)
                                
                                Text(film.year)
                                    .font(.subheadline)
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
                .listStyle(.insetGrouped)
            }
            .navigationTitle("Movies")
        }
    }
}
