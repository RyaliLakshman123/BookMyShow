//
//  TMDBVideoResponse.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 08/02/26.
//

import Foundation

struct TMDBVideoResponse: Decodable {
    let results: [TMDBVideo]
}

struct TMDBVideo: Decodable, Identifiable {
    let id: String
    let key: String
    let site: String
    let type: String
    let official: Bool?
}
