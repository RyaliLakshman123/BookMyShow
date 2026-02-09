//
//  HeroCarouselView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct HeroCarouselView: View {

    let items: [MediaItem]

    var body: some View {
        TabView {
            ForEach(items) { item in
                AsyncImage(url: URL(string: item.posterURL)) { img in
                    img
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(maxWidth: .infinity)
                .frame(height: UIScreen.main.bounds.width * 0.45) // ✅ BookMyShow-like height
                .clipped()
                .cornerRadius(12)
                .padding(.horizontal)
            }
        }
        .frame(height: UIScreen.main.bounds.width * 0.45)
        .tabViewStyle(.page(indexDisplayMode: .automatic))
    }
}

//#Preview {
//    HeroCarouselView()
//}
