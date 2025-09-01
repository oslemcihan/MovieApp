//
//  DownloaderClient.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 28.08.2025.
//

import Foundation

class DownloaderClient {
    
    func filmleriIndir(search : String, completion : @escaping (Result<[Film]?, DownloaderError>) -> Void) {
        
        guard let url = URL(string: "https://www.omdbapi.com/?s=\(search)&apikey=(YOUR_API_KEY)") else {
            return completion(.failure(.yanlisUrl))
        }

        
        URLSession.shared.dataTask(with: url) { (data, response, error) in
            guard let data = data, error == nil else {
                return completion(.failure(.veriGelmedi))
            }
            
            guard let filmCevabi = try? JSONDecoder().decode(GelenFilmeler.self, from : data) else {
                return completion(.failure(.veriIslenmedi))
            }
            
            completion(.success(filmCevabi.filmler))
                 
        }.resume()
        
    }
    
    func filmDetayiniIndir(imdbId : String, completion : @escaping (Result<FilmDetay, DownloaderError>) -> Void) {
        
        guard let url = URL(string: "https://www.omdbapi.com/?i=\(imdbId)&apikey=(YOUR_API_KEY)") else {
            return completion(.failure(.yanlisUrl))
        }


        URLSession.shared.dataTask(with: url) { (data, response, error) in
            guard let data = data, error == nil else {
                return completion(.failure(.veriGelmedi))
            }
            
            guard let gelenFilmDetayi = try? JSONDecoder().decode(FilmDetay.self, from : data) else {
                return completion(.failure(.veriIslenmedi))
            }
            
            completion(.success(gelenFilmDetayi))
        }.resume()
    }
}

enum DownloaderError : Error {
    case yanlisUrl
    case veriGelmedi
    case veriIslenmedi
}
