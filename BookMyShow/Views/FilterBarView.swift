//
//  FilterBarView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI
import Combine

struct FilterBarView: View {

    let onTapSort: () -> Void
    @State private var selectedFilter: String?
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                Button {
                    print("🔥 Sort tapped")
                    onTapSort()
                } label: {
                    filterChip("Sort by", system: "arrow.up.arrow.down")
                }

                chip("₹0 - ₹100")
                chip("₹101 - ₹300")

                Text("Clear filters")
                    .padding(.horizontal, 16)
                    .padding(.vertical, 10)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color.red)
                    )
                    .foregroundColor(.red)
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(.systemBackground))
    }

    
    func chip(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 14, weight: .medium))
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(
                RoundedRectangle(cornerRadius: 20)
                    .fill(selectedFilter == text ? Color.red.opacity(0.1) : Color.white)
            )
            .overlay(
                RoundedRectangle(cornerRadius: 20)
                    .stroke(selectedFilter == text ? Color.red : Color.gray.opacity(0.4), lineWidth: 1)
            )
            .foregroundColor(selectedFilter == text ? .red : .black)
            .onTapGesture { selectedFilter = text }
    }
    
    func filterChip(_ text: String, system: String? = nil) -> some View {
        HStack(spacing: 6) {
            if let system {
                Image(systemName: system)
            }
            Text(text)
        }
        .font(.system(size: 14, weight: .medium))
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white)
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20)
                .stroke(Color.gray.opacity(0.4), lineWidth: 1)
        )
    }
}
