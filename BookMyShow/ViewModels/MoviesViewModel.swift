//
//  MoviesViewModel.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 03/02/26.
//


import Foundation
import SwiftUI
import Combine

@MainActor
final class MoviesViewModel: ObservableObject {

    @Published var city: String = "Bengaluru"
    @Published var totalMovies: Int = 0
    @Published var banners: [BannerDTO] = []
    @Published var filters: [String] = []
    @Published var comingSoon: ComingSoonDTO?
    @Published var movies: [MovieDTO] = []
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?

    func load() async {
        await fetchMovies(language: "All", category: nil)
    }
    
    func fetchMovies(language: String? = nil, category: String? = nil) async {
        print("🟡 fetchMovies called with: \(language ?? "nil")")
        
        isLoading = true
        print("🟡 isLoading = true")
        errorMessage = nil
        
        let languageParam = language ?? "All"
        print("🟡 Calling APIService.fetchHome with: \(languageParam)")
        
        APIService.shared.fetchHome(language: languageParam, category: category) { [weak self] result in
            guard let self else { return }
            
            DispatchQueue.main.async {
                print("🟡 API response received")
                self.isLoading = false
                
                switch result {
                case .success(let response):
                    print("✅ Success: \(response.movies.count) movies")
                    self.city = response.city
                    self.totalMovies = response.totalMovies
                    self.banners = response.banners
                    self.filters = response.filters
                    self.comingSoon = response.comingSoon
                    self.movies = response.movies
                    
                case .failure(let error):
                    print("❌ Error: \(error.localizedDescription)")
                    self.errorMessage = "Failed to fetch movies: \(error.localizedDescription)"
                }
            }
        }
        
        // Add small delay to let the request start
        try? await Task.sleep(nanoseconds: 100_000_000)
    }
}
