//
//  HomeView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//


import SwiftUI

struct HomeView: View {

    @StateObject private var viewModel = HomeViewModel()

    var body: some View {
        ZStack {
            Color(.systemBackground).ignoresSafeArea()

            if viewModel.isLoading {
                ProgressView()
            }
            else if let error = viewModel.errorMessage {
                Text(error)
            }
            else {
                VStack(spacing: 0) {

                    //  FIXED TRANSLUCENT HEADER
                    HomeHeaderView()
                        .zIndex(1) // ensures it stays above scroll content

                    //  SCROLLING CONTENT
                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {

                            // Add some top spacing so content doesn't stick to header
                            Spacer().frame(height: 8)

                            // ✅ FIXED: Changed from ForEach(viewModel.sections) to use enumerated
                            ForEach(Array(viewModel.sections.enumerated()), id: \.offset) { index, section in
                                HomeSectionRenderer(section: section)
                            }

                            Spacer(minLength: 24)
                        }
                    }
                }
            }
        }
        .toolbar(.hidden, for: .tabBar)
        .task {
            await viewModel.loadHome()
        }
    }
}

#Preview {
    HomeView()
}
