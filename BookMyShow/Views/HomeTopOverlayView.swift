//
//  HomeTopOverlayView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//
import SwiftUI

struct HomeTopOverlayView: View {

    var body: some View {
        VStack(spacing: 12) {
            // Header
            HomeHeaderView()

            // Category row (we'll plug real icons later)
            CategoryRowPlaceholder()
        }
        .padding(.top, 8)
        .padding(.bottom, 12)
        .background(.ultraThinMaterial)   //  GLASS EFFECT
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .padding(.horizontal, 12)
    }
}

//MARK: CategoryRowPlaceholder View
struct CategoryRowPlaceholder: View {
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 24) {
                category("Movies")
                category("HSBC Lounge")
                category("Stream")
                category("Mens T20WC")
                category("Music Shows")
                category("Sports")
            }
            .padding(.horizontal, 12)
        }
    }

    func category(_ title: String) -> some View {
        VStack(spacing: 6) {
            Circle()
                .fill(Color.white)
                .frame(width: 44, height: 44)
                .shadow(radius: 2)

            Text(title)
                .font(.caption2)
        }
    }
}
