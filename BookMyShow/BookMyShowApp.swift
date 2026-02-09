//
//  BookMyShowApp.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//

import SwiftUI

@main
struct BookMyShowApp: App {
    
    @StateObject private var homeVM = HomeViewModel()
    @StateObject private var ordersStore = OrdersStore()
    @StateObject private var tabRouter = TabRouter()
    @StateObject private var paymentManager = PaymentManager()
    
    var body: some Scene {
        WindowGroup {
            RootTabView()
                .environmentObject(homeVM)   // SAME INSTANCE EVERYWHERE
                .preferredColorScheme(.light)
                .environmentObject(ordersStore)
                .environmentObject(tabRouter)
                .environmentObject(PaymentManager())
        }
    }
}

//•    @StateObject keeps data alive across tab switches
//•    @EnvironmentObject injects the SAME instance everywhere
//•    Your backend data will:
//•    Load once
//•    Stay in memory
//•    Be available in Profile, Orders, etc.
