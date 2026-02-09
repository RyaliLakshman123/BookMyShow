//
//  CreditsModels.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import Foundation

struct CreditsResponse: Decodable {
    let cast: [CastMember]
    let crew: [CrewMember]
}

struct CastMember: Identifiable, Decodable {
    let id: Int
    let name: String
    let profilePath: String?

    enum CodingKeys: String, CodingKey {
        case id, name
        case profilePath = "profile_path"
    }

    var profileURL: String? {
        guard let profilePath else { return nil }
        return "https://image.tmdb.org/t/p/w185\(profilePath)"
    }
}

struct CrewMember: Identifiable, Decodable {
    let id: Int
    let name: String
    let job: String?
}
