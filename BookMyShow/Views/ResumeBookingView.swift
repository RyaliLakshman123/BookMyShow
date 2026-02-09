//
//  ResumeBookingView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct ResumeBookingView: View {

    let movie: MediaItem

    var body: some View {
        VStack {
            Text("Resume booking for")
                .font(.headline)

            Text(movie.title)
                .font(.title)

            Spacer()

            Text("Seat selection / payment flow goes here")
                .foregroundColor(.gray)

            Spacer()
        }
        .padding()
        .navigationTitle("Resume Booking")
    }
}
