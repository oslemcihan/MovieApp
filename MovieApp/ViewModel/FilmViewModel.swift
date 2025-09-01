//
//  FilmViewModel.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 29.08.2025.
//

import Foundation

class FilmListeViewModel : ObservableObject{ //Bunun sayesinde yayın yapabiliyor oluyoruz
    
    @Published var filmler = [FilmViewModel]() //@Published filmleri yayına almış oluyoruz
    let downloaderClient = DownloaderClient()
    
    func FilmAramasiYap(filmIsmi: String) {
        downloaderClient.filmleriIndir(search: filmIsmi) { (sonuc) in
            switch sonuc {
                case .failure(let hata):
                    print(hata)
            case .success(let filmDizisi):
                if let filmDizisi = filmDizisi {
                    DispatchQueue.main.async { //Eğer arka planda bir işlem yaptıysam (mesela internetten veri indirdim), UI’ı güncellemek için DispatchQueue.main.async kullanmam gerekicek.
                        self.filmler = filmDizisi.map(FilmViewModel.init) // Burada map bir veri setini başka bir veri setinde dönüştürüyor
                    }
                   
                }
            }
        }
    }
}


struct FilmViewModel {
    
    let film : Film
    
    var title : String {
        film.title
    }
    
    var poster : String {
        film.poster
    }
    
    var year : String {
        film.year
    }
    var imbdId : String{
        film.imbdId
    }
}

