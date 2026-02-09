//
//  MoviePosterCard.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import Foundation
import SwiftUI

 struct MoviePosterCard: View {
    
    let item: MediaItem

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            AsyncImage(url: URL(string: item.posterURL)) { img in
                img
                    .resizable()
                    .scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: 140, height: 210)
            .cornerRadius(12)
            .clipped()

            Text(item.title)
                .font(.footnote)
                .fontWeight(.medium)
                .lineLimit(2)
                .frame(width: 140, alignment: .leading)
        }
    }
}
