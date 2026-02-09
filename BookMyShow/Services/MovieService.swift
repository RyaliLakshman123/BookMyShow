//
//  MovieService.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 03/02/26.
//

import Foundation
import SwiftUI

final class MovieService {

    func fetchMoviesPage() async throws -> MoviesResponseDTO {

        try await Task.sleep(nanoseconds: 800_000_000) // simulate network

        return MoviesResponseDTO(
            city: "Bengaluru",
            totalMovies: 58,

            banners: [
                BannerDTO(id: "1", imageUrl: "https://i.imgur.com/stream1.jpg"),
                BannerDTO(id: "2", imageUrl: "https://i.imgur.com/stream2.jpg"),
                BannerDTO(id: "3", imageUrl: "https://i.imgur.com/stream3.jpg")
            ],

            filters: ["New Releases", "Re-releases", "Kannada", "English"],

            comingSoon: ComingSoonDTO(
                title: "Coming Soon",
                subtitle: "Explore Upcoming Movies"
            ),

            movies: [
                MovieDTO(
                    id: "1",
                    title: "Nari Nari Naduma Murari",
                    posterUrl: "https://image.tmdb.org/t/p/w500/9IBc1KNZmVHMwM4J9DWbc81CSTM.jpg",
                    rating: 9.1,
                    votes: "1K+ votes",
                    likes: "36.4K+ likes",
                    language: "telugu",
                    category: "comedy"
                ),
                MovieDTO(
                    id: "2",
                    title: "Anaganaga Oka Raju",
                    posterUrl: "https://image.tmdb.org/t/p/w500/3GGum7CC3Nof0XcoqozMbCKxFb9.jpg",
                    rating: 9.8,
                    votes: "98K+ likes",
                    likes: "98K+ likes",
                    language: "telugu",
                    category: "comedy"
                ),
                MovieDTO(
                    id: "3",
                    title: "Mardaani 3",
                    posterUrl: "https://image.tmdb.org/t/p/w500/7TSIiZLDGA9hbBA6MdGa3krO7he.jpg",
                    rating: 9.3,
                    votes: "9.7K+ votes",
                    likes: nil,
                    language: "telugu",
                    category: "comedy"
                ),
                MovieDTO(
                    id: "4",
                    title: "Shelter",
                    posterUrl: "https://image.tmdb.org/t/p/w500/5f9g3W5k7R9cTzqz5uO0qX0FZpA.jpg",
                    rating: 7.9,
                    votes: "300+ votes",
                    likes: nil,
                    language: "telugu",
                    category: "comedy"
                )
            ]
        )
    }
}
