//
//  SmallMovieCard.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct SmallMovieCard: View {

    let item: MediaItem

    var body: some View {
       
        let width = UIScreen.main.bounds.width * 0.28

        VStack(alignment: .leading, spacing: 6) {

            AsyncImage(url: URL(string: item.posterURL)) { img in
                img.resizable().scaledToFill()
            } placeholder: {
                Color.gray.opacity(0.3)
            }
            .frame(width: width, height: width * 1.45)
            .cornerRadius(10)
            .clipped()

            Text(item.title)
                .font(.caption)
                .lineLimit(2)
        }
        .frame(width: width)
    }
}

//#Preview {
//    SmallMovieCard()
//}
