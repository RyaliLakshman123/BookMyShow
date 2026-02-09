//
//  ContentView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

struct ContentView: View {
    
    @EnvironmentObject var viewModel: HomeViewModel
    @State private var selectedLanguage: String = "All"

    var filteredSections: [HomeSection] {
        guard selectedLanguage != "All" else {
            return viewModel.sections
        }

        return viewModel.sections.map { section in
            guard section.type == .movies_now_showing else {
                return section
            }

            let filteredItems = section.items?.filter {
                $0.language?.lowercased() == selectedLanguage.lowercased()
            }

            return HomeSection(
                id: section.id,
                title: section.title,
                type: section.type,
                items: filteredItems,
                orderItems: section.orderItems
            )
        }
    }

    var body: some View {
        NavigationStack {
            ZStack {
                if viewModel.isLoading {
                    ProgressView()
                } else if let error = viewModel.errorMessage {
                    Text(error)
                } else {
                    VStack(spacing: 0) {

                        HomeHeaderView()

                        ScrollView {
                            VStack(spacing: 16) {

                                //  LANGUAGE CHIPS
                                CategoryRowView(selected: $selectedLanguage)

                                //  USE FILTERED SECTIONS
                                ForEach(filteredSections) { section in
                                    HomeSectionRenderer(section: section)
                                }
                            }
                        }
                    }
                }
            }
        }
        .task {
            await viewModel.loadHome()
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(HomeViewModel())
}
