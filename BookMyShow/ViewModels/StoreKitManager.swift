//
//  StoreKitManager.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 09/02/26.
//

import StoreKit
import SwiftUI
import Combine

@MainActor
class StoreKitManager: ObservableObject {
    
    @Published var products: [Product] = []
    
    private let productIDs = [
        "com.bookmyshow.ticket"
    ]
    
    init() {
        Task {
            await loadProducts()
        }
    }
    
    func loadProducts() async {
        do {
            products = try await Product.products(for: productIDs)
            print("✅ Loaded \(products.count) products")
        } catch {
            print("❌ Failed to load products: \(error)")
        }
    }
    
    func purchaseTicket(amount: Double, seats: [String]) async -> Bool {
        guard let product = products.first else {
            print("❌ No product found")
            return false
        }
        
        do {
            let result = try await product.purchase()
            
            switch result {
            case .success(let verification):
                switch verification {
                case .verified(let transaction):
                    print("✅ Payment successful")
                    await transaction.finish()
                    return true
                case .unverified:
                    print("❌ Unverified transaction")
                    return false
                }
            case .userCancelled:
                print("⚠️ User cancelled")
                return false
            case .pending:
                print("⏳ Payment pending")
                return false
            @unknown default:
                return false
            }
        } catch {
            print("❌ Purchase failed: \(error)")
            return false
        }
    }
}
