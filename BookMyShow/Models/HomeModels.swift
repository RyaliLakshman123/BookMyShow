//
//  HomeModels.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI
import Foundation

// Home Response is kept in array[] because mockAPI stores the data in array means it returns array
typealias HomeAPIResponse = [HomeResponseWrapper]

//MARK: - Top level API response
struct HomeResponseWrapper: Codable {
    let success: Bool
    let sections: [HomeSection]
    
    var ordersSection: HomeSection? {
        sections.first { $0.type == .orders }
    }
}

//MARK: Section Model
struct HomeSection: Identifiable, Codable {
    let id: String
    let title: String
    let type: SectionType
    let items: [MediaItem]?
    var orderItems: [OrderDTO]?
    
    
    enum CodingKeys: String, CodingKey {
        case id, title, type
        case items
        case orderItems
    }
}

//MARK: Movie/Show model
struct MediaItem: Identifiable, Codable {
    let id: Int
    let title: String
    let posterUrl: String
    let rating: Double?
    let cinemas: String?
    let price: String?
    let backdropPath: String?
    let language: String?
    let category: String?
    let votes: String?
    var posterURL: String {
        posterUrl
    }
    
    var backdropPathURL: String {
        "https://image.tmdb.org/t/p/w780\(backdropPath ?? "")"
    }
//    enum CodingKeys: String, CodingKey {
//        case id, title, rating, cinemas, price
//        case posterURL = "posterUrl"
//    }
}


//MARK: Trailer Model
struct Trailer: Codable {
    let type: String
    let key: String
}

//MARK: Theatre Model
struct Theatre: Identifiable {
    let id = UUID()
    let name: String
    let logo: String
    let cancellable: Bool
    let visited: Bool
    let showtimes: [Showtime]
}

//MARK: CalendarDate Model
struct CalendarDate: Identifiable {
    let id = UUID()
    let date: Date
    let label: String
    let dayNumber: String
}


//MARK: Showtime Model
struct Showtime: Identifiable {
    let id = UUID()
    let time: String
    let format: String?   // "GOLD", "DOLBY 7.1", etc
}

// MARK: - Models
struct OrderItem: Identifiable {
    let id = UUID()
    let orderedOn: String
    let poster: String
    let movieName: String
    let language: String
    let showTime: String
    let theatre: String
    let tickets: String
    let audi: String
    let status: OrderStatus
    let statusMessage: String
}

struct OrderDTO: Codable, Identifiable {

    let id: String
    let orderedOn: String
    let movieName: String
    let language: String
    let posterUrl: String
    let showTime: String
    let theatre: String
    let tickets: String
    let audi: String
    let status: String
    let statusMessage: String
    // 💰 MAKE THESE OPTIONAL
    let totalAmount: Double?
    let ticketAmount: Double?
    let convenienceFee: Double?
    let discount: Double?
}

enum OrderStatus {
    case failed
    case finished
    
    var title: String {
        switch self {
        case .failed: return "FAILED"
        case .finished: return "FINISHED"
        }
    }
    
    var color: Color {
        switch self {
        case .failed: return .red
        case .finished: return .gray
        }
    }
}

enum SectionType: String, Codable {
    case poster_carousel
    case resume
    case large_cards
    case small_cards
    case orders
    case movies_banner
    case movies_now_showing
    case movies_coming_soon
}


//MARK: HomeStore
final class HomeStore {
    static let shared = HomeStore()
    private init() {}

    var orders: [OrderDTO]?
}
