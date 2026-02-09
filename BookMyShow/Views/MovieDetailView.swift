//
//  MovieDetailView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct MovieDetailView: View {

    let movie: MediaItem
    @StateObject private var viewModel: MovieDetailViewModel
    let screenWidth = UIScreen.main.bounds.width
    
    init(movie: MediaItem) {
        self.movie = movie
        _viewModel = StateObject(wrappedValue: MovieDetailViewModel(movieId: movie.id))
    }
    private var safeTitle: String {
        viewModel.movieDetail?.title
        ?? movie.title
        ?? "Movie"
    }
    
    var body: some View {
        ZStack(alignment: .bottom) {

            ScrollView(.vertical, showsIndicators: false)  {
                VStack(alignment: .leading, spacing: 16) {

                    // MARK: Poster Card (BookMyShow style)
                    ZStack {
                        if let url = viewModel.movieDetail?.backdropURL {
                            AsyncImage(url: URL(string: url)) { image in
                                image
                                    .resizable()
                                    .scaledToFill()
                            } placeholder: {
                                Color.gray.opacity(0.3)
                            }
                            .frame(height: screenWidth * 0.50) // perfect 16:9 style
                            .frame(maxWidth: .infinity)
                            .clipped()
                        }

                        // Trailer overlay
                        Button {
                            Task {
                                await viewModel.playTrailer()
                            }
                        } label: {
                            Label("Trailer", systemImage: "play.fill")
                        }
                        .padding(.horizontal, 16)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.6))
                        .foregroundColor(.white)
                        .cornerRadius(20)
                    }
                    .clipShape(RoundedRectangle(cornerRadius: 20))
                    .padding(.horizontal)

                    // MARK: Rating Row
                    HStack(spacing: 8) {
                        Image(systemName: "star.fill")
                            .foregroundColor(.red)

                        Text("7.5/10")
                            .fontWeight(.bold)

                        Text("(101K+ Votes)")
                            .foregroundColor(.gray)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundColor(.gray)
                    }
                    .padding(.horizontal)

                    // MARK: Title
                    Text(safeTitle)
                        .font(.title)
                        .fontWeight(.bold)
                        .padding(.horizontal)

                    // MARK: Meta Info
                    Text("3h 3m • Comedy, Horror, Romantic • UA16+ • 9 Jan, 2026")
                        .font(.subheadline)
                        .foregroundColor(.gray)
                        .padding(.horizontal)

                    // MARK: Format Chips
                    HStack {
                        Text("2D, 4DX, DOLBY CINEMA 2D")
                            .font(.caption)
                            .padding(8)
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(6)

                        Text("Telugu, Malayalam, +3")
                            .font(.caption)
                            .padding(8)
                            .background(Color.gray.opacity(0.15))
                            .cornerRadius(6)
                    }
                    .padding(.horizontal)

                    // MARK: Description
                    Text(viewModel.movieDetail?.overview ?? "")
                        .padding(.horizontal)

                    // MARK: Trending Bar
                    HStack(spacing: 10) {
                        Image(systemName: "chart.line.uptrend.xyaxis")
                            .foregroundColor(.blue)

                        Text("4.83K tickets booked in last 1 hour")
                            .fontWeight(.semibold)

                        Spacer()
                    }
                    .padding()
                    .background(Color.blue.opacity(0.15))
                    .cornerRadius(10)
                    .padding(.horizontal)

                    // MARK: Cast Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Cast")
                            .font(.headline)
                            .padding(.horizontal)

                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(viewModel.cast.prefix(15)) { actor in
                                    VStack(alignment: .leading, spacing: 6) {
                                        if let url = actor.profileURL {
                                            AsyncImage(url: URL(string: url)) { img in
                                                img.resizable().scaledToFill()
                                            } placeholder: {
                                                Color.gray.opacity(0.3)
                                            }
                                            .frame(width: screenWidth * 0.22, height: screenWidth * 0.32)
                                            .clipShape(RoundedRectangle(cornerRadius: 12))
                                        } else {
                                            RoundedRectangle(cornerRadius: 12)
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: screenWidth * 0.22, height: screenWidth * 0.32)
                                        }

                                        Text(actor.name)
                                            .font(.caption)
                                            .lineLimit(2)
                                            .frame(width: 100, alignment: .leading)
                                    }
                                }
                            }
                            .padding(.horizontal)
                        }
                    }

                    Spacer(minLength: -20)
                    
                    // MARK: You might also like
                    if !viewModel.recommendations.isEmpty {
                        VStack(alignment: .leading, spacing: 12) {
                            HStack {
                                Text("You might also like")
                                    .font(.headline)

                                Spacer()

                                Text("View All")
                                    .foregroundColor(.red)
                                    .font(.subheadline)
                            }
                            .padding(.horizontal)

                            ScrollView(.horizontal, showsIndicators: false) {
                                HStack(spacing: 12) {
                                    ForEach(viewModel.recommendations) { rec in
                                        VStack(alignment: .leading, spacing: 6) {
                                            if let url = rec.posterURL {
                                                AsyncImage(url: URL(string: url)) { img in
                                                    img.resizable().scaledToFill()
                                                } placeholder: {
                                                    Color.gray.opacity(0.3)
                                                }
                                                .frame(width: screenWidth * 0.28, height: screenWidth * 0.42)
                                                .clipShape(RoundedRectangle(cornerRadius: 12))
                                            }

                                            Text(rec.title)
                                                .font(.caption)
                                                .lineLimit(2)
                                                .frame(width: 120, alignment: .leading)
                                        }
                                    }
                                }
                                .padding(.horizontal)
                            }
                        }
                    }
                }
            }
            .fullScreenCover(isPresented: $viewModel.showTrailer) {
                if let key = viewModel.trailerKey {
                    BookMyShowTrailerPlayerView(
                        videoKey: key,
                        movieTitle: viewModel.movieDetail?.title ?? "Trailer"
                    )
                }
            }
            
            // MARK: Bottom Book Tickets Button
            NavigationLink {
                ShowtimesView(movie: movie)
            } label: {
                Text("Book tickets")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
                    .padding()
            }
        }
        .navigationTitle(safeTitle)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .task {
            do {
                try await Task.sleep(nanoseconds: 100_000_000) // 0.1 second
                await viewModel.load()
            } catch {
                // Task cancelled, ignore
            }
        }
    }
}

#Preview {
    NavigationStack {
        MovieDetailView(
            movie: MediaItem(
                id: 603, // The Matrix TMDB ID (so preview can load real data)
//                tmdbId: 603,
                title: "The Raja Saab",
                posterUrl: "https://image.tmdb.org/t/p/w500/1zCsENKBDBO1BJHjTZDfroeGdzy.jpg",
                rating: 7.5,
                cinemas: "33 cinemas in Chennai",
                price: "₹54",
                backdropPath: "/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg",
                language: "",
                category: "",
                votes: "12345",
                
            )
        )
    }
}

//screenWidth * 0.32  → big
//screenWidth * 0.28  → medium
//screenWidth * 0.24  → small
//screenWidth * 0.20  → compact
