//
//  MovieCardView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 03/02/26.
//


import SwiftUI

struct MovieCardView: View {
    
    let movie: MovieDTO

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {

            // POSTER
            AsyncImage(url: URL(string: movie.posterUrl)) { phase in
                switch phase {
                case .empty:
                    Color.gray.opacity(0.25)
                        .overlay(ProgressView())
                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                case .failure:
                    Color.gray.opacity(0.25)
                        .overlay(
                            Image(systemName: "photo")
                                .foregroundColor(.gray)
                        )
                @unknown default:
                    Color.gray.opacity(0.25)
                }
            }
            .frame(height: 260)
            .clipShape(RoundedRectangle(cornerRadius: 14))

            // LIKES
            if let likes = movie.likes {
                HStack(spacing: 4) {
                    Image(systemName: "hand.thumbsup.fill")
                        .foregroundColor(.green)
                        .font(.caption)

                    Text(likes)
                        .font(.caption)
                        .foregroundColor(.gray)
                }
            }

            // TITLE
            Text(movie.title)
                .font(.headline)
                .lineLimit(1)

            // RATING ROW
            HStack(spacing: 6) {
                Image(systemName: "star.fill")
                    .foregroundColor(.red)
                    .font(.caption)

                Text(String(format: "%.1f", movie.rating))
                    .font(.caption)
                    .fontWeight(.bold)

                Text(movie.votes)
                    .font(.caption)
                    .foregroundColor(.gray)
            }
        }
    }
}

//MARK: FilterChipsView
struct FilterChipsView: View {

    let filters: [String]
    @Binding var selectedFilter: String
    var onFilterChange: (String) -> Void

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 10) {

                Image(systemName: "line.3.horizontal.decrease.circle")
                    .foregroundColor(.red)
                    .font(.title)
                    
                ForEach(filters, id: \.self) { filter in
                    Text(filter)
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(
                            Capsule()
                                .fill(
                                    selectedFilter == filter
                                    ? Color.red.opacity(0.15)
                                    : Color.clear
                                )
                        )
                        .overlay(
                            Capsule()
                                .stroke(
                                    selectedFilter == filter ? Color.red : Color.gray
                                )
                        )
                        .foregroundColor(
                            selectedFilter == filter ? .red : .gray
                        )
                        .onTapGesture {
                            selectedFilter = filter
                            onFilterChange(filter)
                        }
                }
            }
            .padding(.horizontal)
        }
    }
}

//MARK: MoviesView


struct MoviesView: View {
    
    @StateObject private var vm = MoviesViewModel()
    @State private var selectedFilter: String = "All"
    
    var body: some View {
        ZStack {
            ScrollView {
                VStack(spacing: 16) {

                    // HEADER
                    HStack {
                        VStack(alignment: .leading) {
                            Text("Now Showing")
                                .font(.title2)
                                .fontWeight(.bold)

                            Text("\(vm.city) | \(vm.totalMovies) Movies")
                                .foregroundColor(.gray)
                        }

                        Spacer()

                        Image(systemName: "magnifyingglass")
                    }
                    .padding(.horizontal)
                    
                    // DEBUG: Show loading state
                    if vm.isLoading {
                        VStack {
                            ProgressView("Loading movies...")
                            Text("Please wait...")
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        .padding()
                    }
                    
                    // DEBUG: Show error if exists
                    if let errorMessage = vm.errorMessage {
                        VStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle")
                                .font(.largeTitle)
                                .foregroundColor(.red)
                            Text("Error")
                                .font(.headline)
                            Text(errorMessage)
                                .font(.subheadline)
                                .foregroundColor(.gray)
                                .multilineTextAlignment(.center)
                        }
                        .padding()
                        .background(Color.red.opacity(0.1))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }

                    // BANNERS
                    if !vm.banners.isEmpty && !vm.isLoading {
                        BannerCarouselView(banners: vm.banners)
                    } else if vm.banners.isEmpty && !vm.isLoading {
                        Text("No banners available")
                            .foregroundColor(.gray)
                            .padding()
                    }

                    // FILTERS
                    FilterChipsView(
                        filters: [
                            "All",
                                    "New Release",
                                    "Re-release",
                                    "Action",
                                    "Telugu",
                                    "English",
                                    "Hindi",
                                    "Tamil",
                                    "Malayalam",
                                    "Kannada",
                                    "Bengali",
                                    "Gujarati",
                                    "Japanese",
                                    "Korean",
                                    "Silent"
                        ],
                        selectedFilter: $selectedFilter,
                        onFilterChange: { filter in
                            print("🔵 Filter tapped: \(filter)")
                            Task {
                                print("🔵 Calling fetchMovies for: \(filter)")
                                await vm.fetchMovies(language: filter, category: nil)
                            }
                        }
                    )

                    // COMING SOON
                    if let comingSoon = vm.comingSoon, !vm.isLoading {
                        ComingSoonCard(data: comingSoon)
                    }

                    // MOVIE GRID
                    if !vm.isLoading && !vm.movies.isEmpty {
                        LazyVGrid(
                            columns: [
                                GridItem(.flexible(), spacing: 16),
                                GridItem(.flexible(), spacing: 16)
                            ],
                            spacing: 20
                        ) {
                            ForEach(vm.movies) { movie in
                                NavigationLink {
                                    MovieDetailView(
                                        movie: movie.toMediaItem()
                                    )
                                } label: {
                                    MovieCardView(movie: movie)
                                }
                                .buttonStyle(.plain) // IMPORTANT: removes blue highlight
                            }
                        }
                        .padding(.horizontal)
                    } else if !vm.isLoading && vm.movies.isEmpty {
                        VStack(spacing: 12) {
                            Image(systemName: "film.stack")
                                .font(.largeTitle)
                                .foregroundColor(.gray)
                            Text("No movies found")
                                .font(.headline)
                            Text("Try selecting a different filter")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                        .padding(.top, 40)
                    }
                }
                .padding(.bottom, 100)
            }

            // BROWSE BY CINEMAS (FLOATING)
            VStack {
                Spacer()
                HStack {
                    Button("Browse by Cinemas") {}
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(Color(red: 0.82, green: 0.26, blue: 0.35))
                        .foregroundColor(.white)
                        .cornerRadius(30)
                        .shadow(color: Color.black.opacity(0.2), radius: 8, y: 4)
                        .padding()
                    Spacer()
                }
            }
        }
        .task {
            print("🟢 MoviesView appeared - calling load()")
            await vm.load()
            print("🟢 Load completed")
        }
        .onAppear {
            print("🟢 MoviesView onAppear called")
        }
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("PopToMoviesRoot"))) { _ in
            // This view is already the root, so nothing to do
            // But this ensures we're visible when the notification fires
            print("📍 MoviesView: PopToMoviesRoot received")
        }
    }
}


// Preview
extension MoviesViewModel {
    @MainActor
    static func previewVM() -> MoviesViewModel {
        let vm = MoviesViewModel()

        vm.city = "Bengaluru"
        vm.totalMovies = 58

        vm.banners = [
            BannerDTO(id: "1", imageUrl: "https://image.tmdb.org/t/p/w780/9IBc1KNZmVHMwM4J9DWbc81CSTM.jpg")
        ]

        vm.filters = ["New Releases", "Re-releases", "Kannada", "English"]

        vm.comingSoon = ComingSoonDTO(
            title: "Coming Soon",
            subtitle: "Explore Upcoming Movies"
        )

        vm.movies = [
            MovieDTO(
                id: "1",
                title: "Nari Nari Naduma Murari",
                posterUrl: "https://image.tmdb.org/t/p/w500/9IBc1KNZmVHMwM4J9DWbc81CSTM.jpg",
                rating: 9.1,
                votes: "1K+ votes",
                likes: "36.4K+ likes",
                language: "Telugu",
                category: "now_showing"
            ),
            MovieDTO(
                id: "2",
                title: "Anaganaga Oka Raju",
                posterUrl: "https://image.tmdb.org/t/p/w500/3GGum7CC3Nof0XcoqozMbCKxFb9.jpg",
                rating: 9.8,
                votes: "98K+ votes",
                likes: "98K+ likes",
                language: "Telugu",
                category: "now_showing"
            )
        ]

        return vm
    }
}

#Preview {
    MoviesView()
}

//MARK: MainActorPreview
struct MainActorPreview<Content: View>: View {
    let content: Content

    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content()
    }

    var body: some View {
        content
    }
}

// MARK: BannerCarouselView (BookMyShow Style)
struct BannerCarouselView: View {

    let banners: [BannerDTO]
    private let screenWidth = UIScreen.main.bounds.width

    var body: some View {
        TabView {
            ForEach(banners) { banner in
                AsyncImage(url: URL(string: banner.imageUrl)) { image in
                    image
                        .resizable()
                        .scaledToFill()
                } placeholder: {
                    Color.gray.opacity(0.3)
                }
                .frame(
                    width: screenWidth - 32,
                    height: (screenWidth - 32) * 9 / 16
                )
                .clipped()
                .cornerRadius(14)
                .padding(.horizontal, 16)
            }
        }
        .frame(height: (screenWidth - 32) * 9 / 16)
        .tabViewStyle(.page(indexDisplayMode: .automatic))
    }
}

//MARK: ComingSoonCard
struct ComingSoonCard: View {
    let data: ComingSoonDTO

    var body: some View {
        HStack {
            VStack(alignment: .leading) {
                Text(data.title).font(.headline).foregroundColor(.white)
                Text(data.subtitle).foregroundColor(.white.opacity(0.9))
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundColor(.white)
        }
        .padding()
        .background(Color(red: 0.82, green: 0.26, blue: 0.35))
        .cornerRadius(16)
        .padding(.horizontal)
    }
}
