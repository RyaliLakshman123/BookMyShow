//
//  MovieDetailViewModel.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import Foundation
import Combine

@MainActor
class MovieDetailViewModel: ObservableObject {

    // MARK: - Existing Properties (UNCHANGED)
    @Published var movieDetail: MovieDetailResponse?
    @Published var cast: [CastMember] = []
    @Published var crew: [CrewMember] = []
    @Published var isLoading = true
    @Published var recommendations: [RecommendedMovie] = []
 
    let movieId: Int

    // MARK: - NEW: Trailer State
    @Published var trailerKey: String?
    @Published var showTrailer: Bool = false
    @Published var trailerError: String?

    // MARK: - Init
    init(movieId: Int) {
        self.movieId = movieId
    }

    // MARK: - Existing Load Logic
    func load() async {
        do {
            async let details = APIService.shared.fetchMovieDetail(id: movieId)
            async let credits = APIService.shared.fetchCredits(id: movieId)
            async let recs = APIService.shared.fetchRecommendations(id: movieId)

            let (detailResponse, creditsResponse, recommended) =
                try await (details, credits, recs)

            self.movieDetail = detailResponse
            self.cast = creditsResponse.cast
            self.crew = creditsResponse.crew
            self.recommendations = recommended
            self.isLoading = false

        } catch {
            print("❌ Movie detail load error:", error)
            self.isLoading = false
        }
    }

    // MARK: - NEW: Play Trailer (Apple TV style)
    func playTrailer() async {

        let apiKey = "8d0e5bb27c4c28904e24b540f7415a84"
        let urlString =
        "https://api.themoviedb.org/3/movie/\(movieId)/videos?api_key=\(apiKey)"

        guard let url = URL(string: urlString) else {
            trailerError = "Invalid trailer URL"
            return
        }

        do {
            let (data, _) = try await URLSession.shared.data(from: url)
            let response = try JSONDecoder().decode(TMDBVideoResponse.self, from: data)

            // Priority: Trailer → Teaser → Clip
            let priorityTypes = ["Trailer", "Teaser", "Clip"]

            for type in priorityTypes {
                if let video = response.results.first(where: {
                    $0.site == "YouTube" && $0.type == type
                }) {
                    trailerKey = video.key
                    showTrailer = true
                    return
                }
            }

            trailerError = "No trailer available for this movie"

        } catch {
            print("❌ Trailer fetch error:", error)
            trailerError = "Failed to load trailer"
        }
    }
}
