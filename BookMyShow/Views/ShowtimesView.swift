//
//  ShowtimesView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct ShowtimesView: View {

    let movie: MediaItem
    @Environment(\.dismiss) var dismiss
    @State private var showFiltersSheet = false
    @State private var showLanguageSheet = false
    @StateObject private var calendarManager = CalendarManager()
    @State private var showSortSheet = false
    @State private var selectedSort: SortOption = .relevance
    @State private var showSeatSheet = false
    @State private var selectedSeatCount: Int = 2
    @State private var showSeatLayout = false
    
    let theatres: [Theatre] = [
        Theatre(
            name: "PVR: VR Bengaluru, Whitefield Road",
            logo: "pvr",
            cancellable: true,
            visited: true,
            showtimes: [
                Showtime(time: "06:30 PM", format: nil),
                Showtime(time: "08:30 PM", format: "GOLD"),
                Showtime(time: "10:15 PM", format: nil)
            ]
        ),

        Theatre(
            name: "Cinépolis: Nexus Shantiniketan, Bengaluru",
            logo: "cinepolis",
            cancellable: true,
            visited: false,
            showtimes: [
                Showtime(time: "06:45 PM", format: "DOLBY 7.1"),
                Showtime(time: "10:30 PM", format: "DOLBY 7.1")
            ]
        )
    ]

    var body: some View {
  NavigationStack {
         ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 0) {
                    
                    headerView
                    
                    // BMS date row
                    BMSDateStrip()
                    
                    // Telugu • 2D row
                    languageRow
                    
                    // BMS filters
                    FilterBarView {
                        showSortSheet = true
                    }
                    
                    // Theatre list
                    VStack(spacing: 12) {
                        ForEach(theatres) { theatre in
                            TheatreRowView(theatre: theatre) {
                                showSeatSheet = true   // ✅ opens bottom sheet
                            }
                        }
                    }
                    .padding(.top, 12)
                }
            }
        }
    }
        .navigationBarHidden(true)
        .sheet(isPresented: $showFiltersSheet) {
            FiltersSheetView()
        }
        .sheet(isPresented: $showLanguageSheet) {
            LanguageFormatSheetView(movieTitle: movie.title)
                .presentationDetents([.medium])     // 👈 Half sheet
                .presentationDragIndicator(.visible) // 👈 Drag handle
        }
        .sheet(isPresented: $showSortSheet) {
            SortBySheetView(selected: $selectedSort)
                .presentationDetents([.height(320)])
                .presentationDragIndicator(.visible)
        }
        .sheet(isPresented: $showSeatSheet) {
            SeatCountSheetView { seatCount in
                self.selectedSeatCount = seatCount
                self.showSeatLayout = true
            }
        }
        .navigationDestination(isPresented: $showSeatLayout) {
            SeatLayoutView(
                movieTitle: movie.title,
                theatreName: "PVR: VR Bengaluru, Whitefield Road",
                time: "10:00 PM",
                posterUrl: movie.posterURL,
                initialSeatCount: selectedSeatCount // Remove: seatCount: selectedSeatCount,
            )
        }
    }
}

extension Notification.Name {
    static let bookingCompleted = Notification.Name("bookingCompleted")
}

//MARK: headerView
extension ShowtimesView {
    var headerView: some View {
        VStack(spacing: 8) {
            HStack {
                Button {
                    dismiss()
                } label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                }

                VStack(alignment: .leading, spacing: 2) {
                    Text(movie.title)
                        .font(.headline)
                        .fontWeight(.bold)

                    Text("Movie runtime: 3h 3m")
                        .font(.caption)
                        .foregroundColor(.gray)
                }

                Spacer()

                Image(systemName: "magnifyingglass")
                Button {
                    showFiltersSheet = true
                } label: {
                    Image(systemName: "slider.horizontal.3")
                }
            }
            .padding()
        }
        .background(Color(.systemBackground))
    }
}

//MARK: ShowtimeButton
struct ShowtimeButton: View {

    let show: Showtime
    let onTap: () -> Void

    var body: some View {
        Button {
            onTap()
        } label: {
            VStack(spacing: 4) {
                Text(show.time)
                    .font(.subheadline)
                    .fontWeight(.semibold)

                if let format = show.format {
                    Text(format)
                        .font(.caption2)
                        .foregroundColor(.gray)
                }
            }
            .frame(minWidth: 90)
            .padding(.vertical, 10)
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.green, lineWidth: 1)
            )
            .foregroundColor(.green)
        }
        .buttonStyle(.plain)
    }
}

//MARK: languageRow
extension ShowtimesView {
    var languageRow: some View {
        HStack {
            Text("Telugu • 2D")
                .fontWeight(.semibold)

            Spacer()

            Button {
                showLanguageSheet = true
            } label: {
                Text("Change")
                    .foregroundColor(.red)
            }
        }
        .padding()
        .background(Color(.systemBackground))
    }
}

//MARK: SortOption
enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevance"
    case popularity = "Popularity"
    case distance = "Distance"

    var id: String { rawValue }

    var subtitle: String {
        switch self {
        case .relevance: return "Best options for you first"
        case .popularity: return "Show most popular first"
        case .distance: return "Show nearest first"
        }
    }
}
