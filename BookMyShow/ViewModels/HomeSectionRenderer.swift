//
//  HomeSectionRenderer.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct HomeSectionRenderer: View {

    let section: HomeSection

    var body: some View {
        switch section.type {

        case .poster_carousel:
            HeroCarouselView(items: section.items ?? [])

        case .large_cards:
            LargeMovieRailView(title: section.title, items: section.items ?? [])

        case .small_cards:
            SmallMovieRailView(title: section.title, items: section.items ?? [])

        case .resume:
            ResumeBookingSectionView(items: section.items ?? [])

        case .orders:
            // Not implemented yet
            EmptyView()
            
        case .movies_banner,
             .movies_now_showing,
             .movies_coming_soon:
             EmptyView()
        }
    }
}

