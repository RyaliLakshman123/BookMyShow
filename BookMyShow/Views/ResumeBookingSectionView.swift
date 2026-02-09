//
//  ResumeBookingSectionView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI


struct ResumeBookingSectionView: View {

    let items: [MediaItem]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 16) {
                ForEach(items.prefix(5)) { item in
                    ResumeBookingCardView(item: item)
                        .frame(width: UIScreen.main.bounds.width * 0.97)  // ✅ card width like BookMyShow
                }
            }
            .padding(.horizontal)
        }
        .padding(.top, 8)
    }
}
