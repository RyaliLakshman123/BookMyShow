//
//  BMSDateStrip.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct BMSDateStrip: View {

    let days: [(String, String)] = [
        ("TUE","13"), ("WED","14"), ("THU","15"),
        ("FRI","16"), ("SAT","17"), ("SUN","18")
    ]

    @State private var selected = 2

    var body: some View {
        HStack {
            ForEach(0..<days.count, id: \.self) { i in
                VStack(spacing: 4) {
                    Text(days[i].0).font(.caption)
                    Text(days[i].1).font(.title3).fontWeight(.bold)
                    Text("JAN").font(.caption2).foregroundColor(.gray)
                }
                .frame(maxWidth: .infinity)
                .foregroundColor(selected == i ? .black : .gray)
                .onTapGesture {
                    selected = i
                }
            }
        }
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
    }
}
