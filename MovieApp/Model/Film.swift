//
//  Film.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 28.08.2025.
//

import Foundation

struct Film : Codable {
    let title: String
    let year: String
    let imbdId: String
    let type: String
    let poster: String
    
    //Gelen veriyi işleyebilmek için
    private enum CodingKeys : String, CodingKey {
        case title = "Title"
        case year = "Year"
        case imbdId = "imdbID"
        case type = "Type"
        case poster = "Poster"
    }
}

struct GelenFilmeler : Codable {
    let filmler : [Film]
    
    private enum CodingKeys : String, CodingKey {
        case filmler = "Search"
    }
}



