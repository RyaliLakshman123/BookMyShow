//
//  ProfileView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 20/01/26.
//

import SwiftUI

struct ProfileView: View {
    
    @EnvironmentObject var homeVM: HomeViewModel
    @EnvironmentObject var ordersStore: OrdersStore
    @State private var showOrders = false
    
    var body: some View {
        ScrollView {
            VStack(spacing: 16) {
                
                // Header
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Hi Sameer!")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        Button("Edit Profile") {
                            
                        }
                        .font(.subheadline)
                        .foregroundColor(.gray)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "person.circle.fill")
                        .resizable()
                        .frame(width: 48, height: 48)
                        .foregroundColor(.gray)
                }
                .padding(.horizontal)
                .padding(.top, 12)
                
                // Club Card
                HStack {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("CLUB")
                            .font(.headline)
                            .foregroundColor(.white)
                        
                        Text("You have saved ₹93.00 till now!")
                            .foregroundColor(.white)
                            .font(.subheadline)
                        
                        Text("Membership valid till Jan 27, 2026")
                            .foregroundColor(.white.opacity(0.8))
                            .font(.caption)
                    }
                    
                    Spacer()
                    
                    Text("Active")
                        .font(.caption)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(Color.green)
                        .cornerRadius(6)
                        .foregroundColor(.white)
                }
                .padding()
                .background(
                    LinearGradient(
                        colors: [Color.black, Color.gray],
                        startPoint: .leading,
                        endPoint: .trailing
                    )
                )
                .cornerRadius(12)
                .padding(.horizontal)
                
                // Menu List
                VStack(spacing: 0) {
                    NavigationLink(isActive: $showOrders) {
                        YourOrdersView()
                    } label: {
                        profileRow(
                            icon: "bag",
                            title: "Your Orders",
                            subtitle: "View all your bookings & purchases"
                        )
                    }
                    
                    profileRow(icon: "play.tv", title: "Stream Library", subtitle: "Rented & Purchased Movies")
                    profileRow(icon: "creditcard", title: "Play Credit Card", subtitle: "View your card details and offers")
                    profileRow(icon: "questionmark.circle", title: "Help Centre", subtitle: "Need help or have questions?")
                    profileRow(icon: "gearshape", title: "Accounts & Settings", subtitle: "Location, Payments, Permissions & More")
                    
                    profileRow(icon: "gift", title: "Rewards", subtitle: "View your rewards & unlock new ones")
                    profileRow(icon: "tag", title: "Offers", subtitle: "")
                    profileRow(icon: "giftcard", title: "Gift Cards", subtitle: "")
                    profileRow(icon: "fork.knife", title: "Food & Beverages", subtitle: "")
                    profileRow(icon: "megaphone", title: "List your Show", subtitle: "")
                }
                .background(Color.white)
                .cornerRadius(12)
                .padding(.horizontal)
                .foregroundColor(.black)
            }
        }
        .background(Color(.systemGroupedBackground))
        .onReceive(NotificationCenter.default.publisher(for: NSNotification.Name("NavigateToOrders"))) { _ in
            showOrders = true
        }
    }
    
    
    // MARK: - Row
    func profileRow(icon: String, title: String, subtitle: String) -> some View {
        VStack(spacing: 0) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .frame(width: 24)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(title)
                        .font(.system(size: 16, weight: .medium))
                    
                    if !subtitle.isEmpty {
                        Text(subtitle)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .foregroundColor(.gray)
                    .font(.system(size: 13))
            }
            .padding(.horizontal)
            .padding(.vertical, 14)
            
            Divider().padding(.leading, 52)
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView()
    }
    .environmentObject(HomeViewModel())
    .environmentObject(OrdersStore())
}

enum MockData {
    static let orders: [OrderDTO] = [
        OrderDTO(
            id: "1",
            orderedOn: "19 Jan, 2026 at 04:21:57 PM",
            movieName: "Nari Nari Naduma Murari",
            language: "Telugu",
            posterUrl: "https://image.tmdb.org/t/p/w500/9IBc1KNZmVHMwM4J9DWbc81CSTM.jpg",
            showTime: "Mon, 19 Jan, 2026 | 10:00 PM",
            theatre: "PVR: Nexus (Formerly Forum), Koramangala",
            tickets: "4 tickets: PC - E4, E5, E6, E7",
            audi: "AUDI 4",
            status: "failed",
            statusMessage: "We did not receive your payment.",
            totalAmount: 1000.00, ticketAmount: 2220, convenienceFee: 300, discount: 0
        ),
        OrderDTO(
            id: "2",
            orderedOn: "28 Nov, 2025 at 06:33:40 PM",
            movieName: "Andhra King Taluka",
            language: "Telugu",
            posterUrl: "https://image.tmdb.org/t/p/w500/3GGum7CC3Nof0XcoqozMbCKxFb9.jpg",
            showTime: "Sat, 29 Nov, 2025 | 04:15 PM",
            theatre: "PVR: Nexus (Formerly Forum), Koramangala",
            tickets: "2 tickets: QR - L6, L5",
            audi: "AUDI 9",
            status: "finished",
            statusMessage: "Hope you enjoyed the Show!",
            totalAmount: 1000.00, ticketAmount: 2220, convenienceFee: 300, discount: 0
        )
    ]
}

//enum ProfileRoute: Hashable {
//    case orders
//}

////MARK: OrdersLoadingView
//struct OrdersLoadingView: View {
//    @State private var orders: [OrderDTO] = []
//    @State private var isLoading = true
//    
//    var body: some View {
//        Group {
//            if isLoading {
//                ProgressView("Loading orders...")
//            } else if orders.isEmpty {
//                Text("No orders found")
//            } else {
//                YourOrdersView(orders: orders)
//            }
//        }
//        .onAppear {
//            loadOrders()
//        }
//    }
//    
//    private func loadOrders() {
//        APIService.shared.fetchOrders { result in
//            DispatchQueue.main.async {
//                self.isLoading = false
//                switch result {
//                case .success(let fetchedOrders):
//                    self.orders = fetchedOrders
//                    print("✅ Loaded \(fetchedOrders.count) orders from server")
//                case .failure(let error):
//                    print("❌ Failed: \(error)")
//                    self.orders = []
//                }
//            }
//        }
//    }
//}
