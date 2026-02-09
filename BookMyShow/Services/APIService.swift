//
//  APIService.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
// 8d0e5bb27c4c28904e24b540f7415a84


import Foundation

private let apiKey = "8d0e5bb27c4c28904e24b540f7415a84"

// MARK: API Errors
enum APIError: Error, LocalizedError {
    case invalidURL
    case noData
    case decodingFailed
    case serverError(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "Invalid URL"
        case .noData:
            return "No data from server"
        case .decodingFailed:
            return "Failed to decode server response"
        case .serverError(let msg):
            return msg
        }
    }
}

// MARK: API Service (Singleton)
final class APIService {

    static let shared = APIService()
    private init() {}

    private let baseURL = "https://bookmyshow-backend-va6v.onrender.com"
    
    // MARK: - HomeViewModel Methods
    
    // Method 1: For HomeViewModel (home screen sections)
    func fetchHome(completion: @escaping (Result<HomeAPIResponse, Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/home-sections") else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        print("🔵 APIService: Fetching home sections from \(url)")
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                print("❌ Network error: \(error)")
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                print("❌ No data")
                completion(.failure(APIError.noData))
                return
            }
            
            print("🔵 Data received: \(data.count) bytes")
            
            // Debug: Print raw JSON
            if let jsonString = String(data: data, encoding: .utf8) {
                print("📦 Raw JSON: \(jsonString.prefix(500))...")
            }
            
            do {
                let homeResponse = try JSONDecoder().decode(HomeAPIResponse.self, from: data)
                print("✅ Decoded home sections successfully")
                completion(.success(homeResponse))
            } catch {
                print("❌ Decode error: \(error)")
                completion(.failure(APIError.decodingFailed))
            }
        }.resume()
    }

    // MARK: - MoviesViewModel Methods
    
    // Method 2: For MoviesViewModel (movies screen with language filter)
    func fetchHome(language: String, category: String? = nil, completion: @escaping (Result<MoviesResponseDTO, Error>) -> Void) {
        var urlString = "\(baseURL)/home?language=\(language)"
        
        if let category = category {
            let categoryParam = category.lowercased().replacingOccurrences(of: " ", with: "_")
            urlString += "&category=\(categoryParam)"
        }
        
        print("🔴 APIService: Fetching movies \(urlString)")
        
        guard let url = URL(string: urlString) else {
            print("❌ Invalid URL")
            completion(.failure(APIError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            print("🔴 Got response")
            
            if let error = error {
                print("❌ Network error: \(error)")
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                print("❌ No data")
                completion(.failure(APIError.noData))
                return
            }
            
            print("🔴 Data received: \(data.count) bytes")
            
            do {
                let moviesResponse = try JSONDecoder().decode(MoviesResponseDTO.self, from: data)
                print("✅ Decoded: \(moviesResponse.movies.count) movies")
                completion(.success(moviesResponse))
            } catch {
                print("❌ Decode error: \(error)")
                completion(.failure(APIError.decodingFailed))
            }
        }.resume()
    }

    // MARK: - Orders Methods
    
    // Method 3: For Orders from Render backend
    func fetchOrders(completion: @escaping (Result<[OrderDTO], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/orders") else {
            completion(.failure(APIError.invalidURL))
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else {
                completion(.failure(APIError.noData))
                return
            }
            
            do {
                let orders = try JSONDecoder().decode([OrderDTO].self, from: data)
                print("✅ Fetched \(orders.count) orders from server")
                completion(.success(orders))
            } catch {
                print("❌ Orders decode error: \(error)")
                completion(.failure(APIError.decodingFailed))
            }
        }.resume()
    }
    
    // MARK: - Movie Detail Methods
    func fetchMovieDetail(id: Int) async throws -> MovieDetailResponse {
        let url = URL(string: "https://api.themoviedb.org/3/movie/\(id)?api_key=\(apiKey)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(MovieDetailResponse.self, from: data)
    }

    func fetchCredits(id: Int) async throws -> CreditsResponse {
        let url = URL(string: "https://api.themoviedb.org/3/movie/\(id)/credits?api_key=\(apiKey)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        return try JSONDecoder().decode(CreditsResponse.self, from: data)
    }
    
    func fetchRecommendations(id: Int) async throws -> [RecommendedMovie] {
        let url = URL(string: "https://api.themoviedb.org/3/movie/\(id)/recommendations?api_key=\(apiKey)")!
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoded = try JSONDecoder().decode(RecommendationsResponse.self, from: data)
        return decoded.results
    }
}
