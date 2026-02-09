//
//  TheatreRowView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

import SwiftUI

struct TheatreRowView: View {

    let theatre: Theatre
    let onTimeTap: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {

            // Top row
            HStack(alignment: .top, spacing: 12) {

                Image("theatre")
                    .resizable()
                    .scaledToFit()
                    .frame(width: 40, height: 40)

                VStack(alignment: .leading, spacing: 6) {
                    HStack {
                        Text(theatre.name)
                            .font(.headline)
                            .fixedSize(horizontal: false, vertical: true)

                        Image(systemName: "info.circle")
                            .foregroundColor(.gray)
                    }

                    Text(theatre.cancellable ? "Cancellation available" : "Non-cancellable")
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Spacer()

                VStack(alignment: .trailing, spacing: 6) {
                    Image(systemName: "heart")
                        .foregroundColor(.gray)

                    if theatre.visited {
                        Text("Visited")
                            .font(.caption2)
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.15))
                            .foregroundColor(.blue)
                            .cornerRadius(4)
                    }
                }
            }

            // Showtime row
            HStack(spacing: 12) {
                ForEach(theatre.showtimes) { show in
                    ShowtimeButton(show: show) {
                        onTimeTap()   // ✅ THIS opens seat sheet
                    }
                }
            }
        }
        .padding()
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
        )
        .shadow(color: .black.opacity(0.05), radius: 4, y: 2)
        .padding(.horizontal)
    }
}


struct ResumeBookingCard: View {
    var body: some View {
        HStack(spacing: 16) {

            Image(systemName: "ticket.fill")
                .font(.largeTitle)
                .foregroundColor(.red)

            VStack(alignment: .leading) {
                Text("Resume your booking")
                    .fontWeight(.bold)

                Text("You have seats reserved in 1 theatre")
                    .font(.caption)
                    .foregroundColor(.gray)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .foregroundColor(.gray)
        }
        .padding()
        .background(Color.white)
        .cornerRadius(12)
        .padding(.horizontal)
    }
}

