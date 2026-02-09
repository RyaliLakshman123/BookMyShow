//
//  SortBySheetView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//


import SwiftUI

struct SortBySheetView: View {

    @Binding var selected: SortOption
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(spacing: 0) {

            // 🔹 Drag Indicator
            Capsule()
                .fill(Color.gray.opacity(0.4))
                .frame(width: 40, height: 5)
                .padding(.top, 8)
                .padding(.bottom, 12)

            // 🔹 Title
            HStack {
                Text("Sort by")
                    .font(.headline)
                    .fontWeight(.bold)

                Spacer()
            }
            .padding(.horizontal)
            .padding(.bottom, 8)

            Divider()

            // 🔹 Options
            VStack(spacing: 0) {
                ForEach(SortOption.allCases) { option in
                    Button {
                        selected = option
                        dismiss()
                    } label: {
                        HStack(alignment: .top, spacing: 12) {

                            VStack(alignment: .leading, spacing: 4) {
                                Text(option.rawValue)
                                    .font(.system(size: 17, weight: .medium))
                                    .foregroundColor(.black)

                                Text(option.subtitle)
                                    .font(.system(size: 13))
                                    .foregroundColor(.gray)
                            }

                            Spacer()

                            Image(systemName: selected == option ? "largecircle.fill.circle" : "circle")
                                .font(.system(size: 22))
                                .foregroundColor(.red)
                        }
                        .padding(.horizontal)
                        .padding(.vertical, 14)
                    }
                    .buttonStyle(.plain)

                    if option != SortOption.allCases.last {
                        Divider()
                            .padding(.leading)
                    }
                }
            }

            Spacer(minLength: 20)
        }
        .presentationDetents([.height(320)])   //  BookMyShow height
        .presentationDragIndicator(.visible)
    }
}

#Preview {
    SortBySheetView(selected: .constant(.relevance))
}
