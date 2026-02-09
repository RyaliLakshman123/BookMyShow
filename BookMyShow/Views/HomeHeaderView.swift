//
//  HomeHeaderView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct HomeHeaderView: View {

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {

            HStack {
                VStack(alignment: .leading, spacing: 2) {
                    Text("It All Starts Here!")
                        .font(.title3)
                        .fontWeight(.bold)

                    HStack(spacing: 4) {
                        Text("Melakottaiyur, Chennai")
                            .font(.subheadline)
                            .foregroundColor(.red)

                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }

                Spacer()

                HStack(spacing: 18) {
                    Image(systemName: "magnifyingglass")
                        .font(.title3)

                    ZStack(alignment: .topTrailing) {
                        Image(systemName: "bell")
                            .font(.title3)

                        Circle()
                            .fill(Color.red)
                            .frame(width: 8, height: 8)
                            .offset(x: 6, y: -4)
                    }

                    Text("CLUB")
                        .font(.footnote)
                        .fontWeight(.bold)
                        .padding(.horizontal, 10)
                        .padding(.vertical, 6)
                        .background(
                            RoundedRectangle(cornerRadius: 6)
                                .fill(Color.yellow.opacity(0.25))
                        )
                        .foregroundColor(.orange)
                }
            }
        }
        .padding(.horizontal)
        .padding(.top, 12)
        .padding(.bottom, 12)
        //  THIS IS THE MAGIC
        .background(
            Rectangle()
                .fill(.ultraThickMaterial)
                .ignoresSafeArea(edges:.top)
                .padding(.top, -60)
        )
        
    }
}

#Preview {
    HomeHeaderView()
}
