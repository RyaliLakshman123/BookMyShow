//
//  RecommendationsResponse.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import Foundation

struct RecommendationsResponse: Decodable {
    let results: [RecommendedMovie]
}

struct RecommendedMovie: Identifiable, Decodable {
    let id: Int
    let title: String
    let posterPath: String?

    enum CodingKeys: String, CodingKey {
        case id, title
        case posterPath = "poster_path"
    }

    var posterURL: String? {
        guard let posterPath else { return nil }
        return "https://image.tmdb.org/t/p/w342\(posterPath)"
    }
}
