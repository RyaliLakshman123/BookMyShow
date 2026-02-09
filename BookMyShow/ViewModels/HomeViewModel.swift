//
//  HomeViewModel.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 11/01/26.
//


import Foundation
import Combine

final class HomeViewModel: ObservableObject {
    
    @Published var isLoading: Bool = false
    @Published var sections: [HomeSection] = []
    @Published var errorMessage: String?
    @Published var orders: [OrderDTO] = []
    
    //MARK: Load Home Data
    func loadHome() {
        isLoading = true
        errorMessage = nil
        sections = []
        
        APIService.shared.fetchHome { [weak self] result in
            guard let self = self else { return }
            
            //  WRAP EVERYTHING IN DispatchQueue.main.async
            DispatchQueue.main.async {
                self.isLoading = false
                
                switch result {
                case .success(let apiArray):
                    guard let first = apiArray.first else {
                        self.errorMessage = "Empty server response"
                        return
                    }

                    if first.success {
                        self.sections = first.sections
                        
                        // STORE ORDERS GLOBALLY FOR PROFILE → YOUR ORDERS
                        if let ordersSection = first.ordersSection {
                            HomeStore.shared.orders = ordersSection.orderItems
                        }
                        
                    } else {
                        self.errorMessage = "Server returned failure"
                    }
                    
                case .failure(let error):
                    self.errorMessage = error.localizedDescription
                }
            }
        }
    }
    
    func insertNewOrder(_ order: OrderDTO) {
        if let index = sections.firstIndex(where: { $0.type == .orders }) {
            sections[index].orderItems?.insert(order, at: 0)
        }
    }
    
    func fetchOrders() {
        // Get orders section from your home API
        guard let ordersSection = sections.first(where: { $0.type == .orders }) else {
            print("❌ No orders section found")
            return
        }
        
        self.orders = ordersSection.orderItems ?? []
        print("✅ Loaded \(orders.count) orders")
    }
}
