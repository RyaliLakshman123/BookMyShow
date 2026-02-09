//
//  YourOrdersView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 20/01/26.
//

import SwiftUI


struct YourOrdersView: View {

    @EnvironmentObject var ordersStore: OrdersStore
    @Environment(\.dismiss) var dismiss
    @State private var selectedOrder: OrderDTO? = nil

    var body: some View {
        ZStack {
            Color(.systemGroupedBackground).ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 16) {

                    if ordersStore.orders.isEmpty {
                        Text("No bookings yet")
                            .foregroundColor(.gray)
                            .padding(.top, 40)
                    } else {
                        ForEach(ordersStore.orders) { order in
                            NavigationLink {
                                SmallTicketSheetView(order: order)
                            } label: {
                                OrderCardView(order: order)
                            }
                        }
                    }
                }
                .padding(.top, 12)
                .padding(.horizontal)
            }
        }
        .navigationTitle("Your Orders")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar(.hidden, for: .tabBar)
        .onAppear {
            print("🔴 ORDERS COUNT:", ordersStore.orders.count)
        }
    }
}

#Preview {
    NavigationStack {
        YourOrdersView()
    }
    .environmentObject({
        let store = OrdersStore()
        store.orders = [
            OrderDTO(
                id: "1",
                orderedOn: "19 Jan, 2026 at 04:21:57 PM",
                movieName: "Nari Nari Naduma Murari",
                language: "Telugu",
                posterUrl: "https://image.tmdb.org/t/p/w500/9IBc1KNZmVHMwM4J9DWbc81CSTM.jpg",
                showTime: "Mon, 19 Jan, 2026 | 10:00 PM",
                theatre: "PVR: Nexus, Koramangala",
                tickets: "4 tickets: PC - E4, E5, E6, E7",
                audi: "AUDI 4",
                status: "failed",
                statusMessage: "We did not receive your payment.",
                totalAmount: 1000,
                ticketAmount: 2220,
                convenienceFee: 300,
                discount: 0
            )
        ]
        return store
    }())
}
