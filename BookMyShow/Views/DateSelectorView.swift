//
//  DateSelectorView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct DateSelectorView: View {

    let dates: [(String, String)] = [
        ("SUN", "11"), ("MON", "12"), ("TUE", "13"),
        ("WED", "14"), ("THU", "15"), ("SAT", "17")
    ]

    @State private var selected = 0

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(0..<dates.count, id: \.self) { i in
                    VStack(spacing: 4) {
                        Text(dates[i].0).font(.caption)
                        Text(dates[i].1).font(.title3).fontWeight(.bold)
                        Text("JAN").font(.caption2)
                    }
                    .frame(width: 60, height: 80)
                    .background(selected == i ? Color.red : Color.white)
                    .foregroundColor(selected == i ? .white : .black)
                    .cornerRadius(12)
                    .onTapGesture { selected = i }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(.systemBackground))
    }
}


