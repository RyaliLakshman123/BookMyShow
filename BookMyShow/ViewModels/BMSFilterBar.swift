//
//  BMSFilterBar.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct BMSFilterBar: View {
    
    @State private var showSortSheet = false
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {

                Button {
                    showSortSheet = true
                } label: {
                    filterChip("Sort by", system: "arrow.up.arrow.down")
                }
                .buttonStyle(.plain)
                filterChip("₹0 - ₹100")
                filterChip("₹101 - ₹200")
                filterChip("₹201 - ₹300")

            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(.systemBackground))
    }

    func filterChip(_ text: String, system: String? = nil) -> some View {
        HStack {
            if let system {
                Image(systemName: system)
            }
            Text(text)
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.4))
        )
    }
}


