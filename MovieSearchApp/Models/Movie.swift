//
//  Movie.swift
//  MovieSearchApp
//
//  Created by sayyid.maulana.yakin on 16/12/24.
//

import Foundation

struct Movie: Identifiable, Codable {
    let id = UUID()
    let title: String
    let year: String
    let poster: String
    
    enum CodingKeys: String, CodingKey {
        case title = "Title"
        case year = "Year"
        case poster = "Poster"
    }
}

struct SearchResult: Codable {
    let search: [Movie]
    
    enum CodingKeys: String, CodingKey {
        case search = "Search"
    }
}
