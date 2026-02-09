//
//  MovieDetailResponse.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import Foundation

struct MovieDetailResponse: Decodable {
    let id: Int
    let title: String
    let overview: String
    let backdropPath: String?

    enum CodingKeys: String, CodingKey {
        case id, title, overview
        case backdropPath = "backdrop_path"
    }

    var backdropURL: String? {
        guard let backdropPath else { return nil }
        return "https://image.tmdb.org/t/p/w780\(backdropPath)"
    }
}
