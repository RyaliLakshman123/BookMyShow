//
//  MovieDTO.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 03/02/26.
//

import Foundation
import SwiftUI

struct MoviesResponseDTO: Decodable {
    let city: String
    let totalMovies: Int
    let banners: [BannerDTO]
    let filters: [String]
    let comingSoon: ComingSoonDTO
    let movies: [MovieDTO]
}

struct BannerDTO: Identifiable, Decodable {
    let id: String
    let imageUrl: String
}

struct ComingSoonDTO: Decodable {
    let title: String
    let subtitle: String
}

struct MovieDTO: Identifiable, Decodable {
    let id: String
    let title: String
    let posterUrl: String
    let backdropUrl: String?
    let rating: Double
    let votes: String
    let likes: String?
    let language: String
    let category: String
    
    enum CodingKeys: String, CodingKey {
        case id, title, posterUrl, rating, votes, likes, language, category, backdropUrl
    }
    
    // Manual initializer for creating MovieDTO directly
    init(id: String, title: String, posterUrl: String, backdropUrl: String? = nil, rating: Double, votes: String, likes: String?, language: String, category: String) {
        self.id = id
        self.title = title
        self.posterUrl = posterUrl
        self.backdropUrl = backdropUrl  // ✅ Fixed order
        self.rating = rating
        self.votes = votes
        self.likes = likes
        self.language = language
        self.category = category
    }
    
    // Decoder initializer (already exists)
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        
        if let intId = try? container.decode(Int.self, forKey: .id) {
            self.id = String(intId)
        } else {
            self.id = try container.decode(String.self, forKey: .id)
        }
        
        self.title = try container.decode(String.self, forKey: .title)
        self.posterUrl = try container.decode(String.self, forKey: .posterUrl)
        self.rating = try container.decode(Double.self, forKey: .rating)
        self.votes = try container.decode(String.self, forKey: .votes)
        self.likes = try? container.decode(String.self, forKey: .likes)
        self.language = try container.decode(String.self, forKey: .language)
        self.category = try container.decode(String.self, forKey: .category)
        self.backdropUrl = try? container.decode(String.self, forKey: .backdropUrl)
    }
}

// MARK: - MovieDTO → MediaItem Mapper
extension MovieDTO {
    
    func toMediaItem() -> MediaItem {
        MediaItem(
            id: Int(id) ?? 0,
            title: title,
            posterUrl: posterUrl,
            rating: rating,
            cinemas: "",
            price: "",
            backdropPath: nil,
            language: language ?? "",
            category: category ?? "",
            votes: votes
        )
    }
}
