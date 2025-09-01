//
//  FilmDetay.swift
//  MovieApp
//
//  Created by Özlem CİHAN on 1.09.2025.
//

import Foundation

struct FilmDetay : Codable {
    let title : String
    let year : String
    let genre : String
    let director : String
    let writer : String
    let actors : String
    let plot : String
    let awards : String
    let poster : String
    let imdbRating : String
    let metaScore : String
    let imdbId : String
    
    private enum CodingKeys : String, CodingKey {
        case title = "Title"
        case year = "Year"
        case genre = "Genre"
        case director = "Director"
        case writer = "Writer"
        case actors = "Actors"
        case plot = "Plot"
        case imdbRating = "imdbRating"
        case metaScore = "Metascore"
        case imdbId = "imdbID"
        case awards = "Awards"
        case poster = "Poster"
    }
    
}
