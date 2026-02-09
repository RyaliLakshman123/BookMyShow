//
//  FiltersSheetView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct FiltersSheetView: View {

    @Environment(\.dismiss) var dismiss

    @State private var selectedPrice: String? = nil
    @State private var selectedFormats: Set<String> = []
    @State private var selectedTimes: Set<String> = []

    let priceRanges = [
        "₹0 - ₹100", "₹101 - ₹200", "₹201 - ₹300",
        "₹301 - ₹400", "₹401 - ₹500", "₹501 - ₹600",
        "₹601 - ₹700", "₹701 - ₹800", "₹801 - ₹900",
        "₹901 - ₹1000", "₹1001 - ₹1200", "Above ₹1500"
    ]

    let formats = ["Dolby", "Laser", "Dolby Atmos", "Insignia", "Luxe", "4K"]
    let times = ["Morning", "Afternoon", "Evening", "Night"]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 24) {

                    // PRICE RANGE
                    sectionHeader("PRICE RANGE")

                    chipGrid(items: priceRanges, singleSelect: true)

                    // FORMATS
                    sectionTitle("SPECIAL FORMATS")

                    chipGrid(items: formats, singleSelect: false)

                    // TIME
                    sectionHeader("PREFERRED TIME")

                    VStack(spacing: 16) {
                        timeRow("Morning", "12:00 AM - 11:59 AM")
                        timeRow("Afternoon", "12:00 PM - 3:59 PM")
                        timeRow("Evening", "4:00 PM - 6:59 PM")
                        timeRow("Night", "7:00 PM - 11:59 PM")
                    }

                    Spacer(minLength: 120)
                }
                .padding()
            }
            .safeAreaInset(edge: .bottom) {
                bottomButtons
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar(.hidden, for: .tabBar)
        }
    }

    // MARK: - Components

    func sectionTitle(_ text: String) -> some View {
        Text(text)
            .font(.caption)
            .foregroundColor(.gray)
    }

    func chipGrid(items: [String], singleSelect: Bool) -> some View {
        LazyVGrid(columns: [GridItem(.adaptive(minimum: 110))], spacing: 12) {
            ForEach(items, id: \.self) { item in
                let isSelected = selectedFormats.contains(item) || selectedPrice == item

                Button {
                    if singleSelect {
                        selectedPrice = item
                    } else {
                        if selectedFormats.contains(item) {
                            selectedFormats.remove(item)
                        } else {
                            selectedFormats.insert(item)
                        }
                    }
                } label: {
                    Text(item)
                        .font(.subheadline)
                        .foregroundColor(isSelected ? .white : .red)
                        .padding(.vertical, 10)
                        .frame(maxWidth: .infinity)
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(isSelected ? Color.red : Color.clear)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.gray.opacity(0.4))
                        )
                }
            }
        }
    }

    func timeRow(_ title: String, _ subtitle: String) -> some View {
        Button {
            if selectedTimes.contains(title) {
                selectedTimes.remove(title)
            } else {
                selectedTimes.insert(title)
            }
        } label: {
            HStack {
                VStack(alignment: .leading) {
                    Text(title)
                        .foregroundColor(.black)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Spacer()

                Image(systemName: selectedTimes.contains(title) ? "checkmark.square.fill" : "square")
                    .foregroundColor(selectedTimes.contains(title) ? .red : .gray)
            }
        }
    }
    
    func sectionHeader(_ text: String) -> some View {
        HStack {
            Text(text)
                .font(.caption)
                .foregroundColor(.gray)
                .padding(.horizontal)
                .padding(.vertical, 8)

            Spacer()
        }
        .background(Color(.systemGray6))
    }

    var bottomButtons: some View {
        HStack(spacing: 16) {
            Button("Reset") {
                selectedPrice = nil
                selectedFormats.removeAll()
                selectedTimes.removeAll()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(Color.red)
            )
            .foregroundColor(.red)

            Button("Apply Filters") {
                dismiss()
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.red)
            .foregroundColor(.white)
            .cornerRadius(12)
        }
        .padding()
        .background(Color(.systemBackground))
    }
}
