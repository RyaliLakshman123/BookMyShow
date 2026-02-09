//
//  ResumeBookingView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct SmallMovieRailView: View {

    let title: String
    let items: [MediaItem]

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            HStack {
                Text(title)
                    .font(.title3)
                    .fontWeight(.bold)

                Spacer()

                Text("See All")
                    .foregroundColor(.red)
                    .font(.subheadline)
            }
            .padding(.horizontal)

            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ForEach(items) { item in
                        SmallMovieCard(item: item)
                    }
                }
                .padding(.horizontal)
            }
        }
    }
}

//#Preview {
//    ResumeBookingView()
//}
