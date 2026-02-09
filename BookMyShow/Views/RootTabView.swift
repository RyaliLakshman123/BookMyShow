//
//  RootTabView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 20/01/26.
//

import SwiftUI

struct RootTabView: View {

//    @EnvironmentObject var homeVM: HomeViewModel
    @EnvironmentObject var tabRouter: TabRouter   // FROM APP ROOT

    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithDefaultBackground()

        // Selected tab
        appearance.stackedLayoutAppearance.selected.iconColor = .systemRed
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [
            .foregroundColor: UIColor.systemRed
        ]

        // Unselected tabs
        appearance.stackedLayoutAppearance.normal.iconColor = .gray
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [
            .foregroundColor: UIColor.gray
        ]

        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }

    var body: some View {
        TabView(selection: $tabRouter.selectedTab) {

            // 🏠 HOME
            NavigationStack {
                ContentView()
            }
            .tabItem {
                Image(systemName: "house.fill")
                Text("Home")
            }
            .tag(0)

            // 🎬 MOVIES
            NavigationStack {
                MoviesView()
            }
            .tabItem {
                Image(systemName: "film.fill")
                Text("Movies")
            }
            .tag(1)

            // 🎟️ YOUR ORDERS
            NavigationStack {
                EmptyView()
            }
            .tabItem {
                Image(systemName: "ticket.fill")
                Text("Live Events")
            }
            .tag(2)

            // 👤 PROFILE
            NavigationStack {
                ProfileView()
            }
            .tabItem {
                Image(systemName: "person.fill")
                Text("Profile")
            }
            .tag(3)
        }
        .toolbarBackground(.visible, for: .tabBar)
    }
}

#Preview {
    RootTabView()
        .environmentObject(HomeViewModel())
        .environmentObject(TabRouter())
        .environmentObject(OrdersStore())
}

