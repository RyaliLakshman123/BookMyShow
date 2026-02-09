//
//  CategoryRowView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct CategoryRowView: View {
    
    @Binding var selected: String

    let languages = [
        "All",
        "Telugu",
        "English",
        "Hindi",
        "Tamil",
        "Malayalam",
        "Kannada",
        "Bengali",
        "Gujarati"
    ]

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(languages, id: \.self) { lang in
                    Text(lang)
                        .font(.subheadline)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(
                                    selected == lang
                                    ? Color.red.opacity(0.15)
                                    : Color.clear
                                )
                        )
                        .overlay(
                            Capsule()
                                .stroke(
                                    selected == lang ? Color.red : Color.gray.opacity(0.4)
                                )
                        )
                        .foregroundColor(
                            selected == lang ? .red : .gray
                        )
                        .onTapGesture {
                            selected = lang
                        }
                }
            }
            .padding(.horizontal)
        }
    }
}

//#Preview {
//    CategoryRowView()
//}
