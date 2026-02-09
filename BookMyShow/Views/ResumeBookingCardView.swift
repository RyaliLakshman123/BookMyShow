//
//  ResumeBookingCardView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct ResumeBookingCardView: View {

    let item: MediaItem

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // ✅ Title INSIDE the card (like BookMyShow)
            HStack {
                Text("Pick Up Where You Left Off")
                    .font(.headline)
                    .fontWeight(.bold)

                Spacer()

                Image(systemName: "xmark")
                    .foregroundColor(.gray)
            }

            HStack(alignment: .top, spacing: 12) {

                // Poster
                AsyncImage(url: URL(string: item.posterURL)) { img in
                    img.resizable().scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(width: 90, height: 130)
                .cornerRadius(10)
                .clipped()

                // Info
                VStack(alignment: .leading, spacing: 6) {
                    Text(item.title)
                        .font(.headline)

                    if let rating = item.rating {
                        Text("Rating: \(rating)")
                            .font(.subheadline)
                            .foregroundColor(.gray)
                    }

                    if let cinemas = item.cinemas {
                        Text("Now showing in \(cinemas)")
                            .font(.subheadline)
                            .fontWeight(.semibold)
                    }

                    if let price = item.price {
                        Text("Tickets starting from \(price)")
                            .font(.subheadline)
                            .foregroundColor(.orange)
                    }
                }

                Spacer()
            }

            // ✅ Resume button
            NavigationLink {
                MovieDetailView(movie: item)
            } label: {
                Text("Resume booking")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 14)
                    .background(Color.red)
                    .cornerRadius(12)
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.secondarySystemBackground))
        )
        .padding(.horizontal)
    }
}

#Preview {
    ResumeBookingCardView(
        item: MediaItem(
            id: 1,
            title: "The Raja Saab",
            posterUrl: "https://image.tmdb.org/t/p/original/1zCsENKBDBO1BJHjTZDfroeGdzy.jpg",
            rating: 7.5,
            cinemas: "33 cinemas in Chennai",
            price: "₹54",
            backdropPath: "",
            language: "",
            category: "",
            votes: ""
        )
    )
}
