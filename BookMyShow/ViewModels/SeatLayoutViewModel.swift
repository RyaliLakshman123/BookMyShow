//
//  SeatLayoutViewModel.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 08/02/26.
//

import Foundation
import Combine

@MainActor
class SeatLayoutViewModel: ObservableObject {

    let seatPrice: Double

    @Published var seatCount: Int = 0
    @Published var ticketAmount: Double = 0
    @Published var convenienceFee: Double = 30
    @Published var discount: Double = 0
    @Published var totalAmount: Double = 0

    init(seatPrice: Double) {
        self.seatPrice = seatPrice
    }

    func confirmSeatCount(_ seatCount: Int) {
        self.seatCount = seatCount
        self.ticketAmount = Double(seatCount) * seatPrice
        self.totalAmount = ticketAmount + convenienceFee - discount
    }
}

@MainActor
class OrdersStore: ObservableObject {
    @Published var orders: [OrderDTO] = []
}

// Make TabRouter global
final class TabRouter: ObservableObject {
    @Published var selectedTab: Int = 0
}

