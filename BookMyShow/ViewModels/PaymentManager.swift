//
//  PaymentManager.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 17/01/26.
//

import Foundation
import LocalAuthentication
import Combine

final class PaymentManager: ObservableObject {

    func authenticateAndPay(
        amount: Int,
        seats: [String],
        onSuccess: @escaping () -> Void,
        onFailure: @escaping () -> Void
    ) {
        let context = LAContext()
        var error: NSError?

        if context.canEvaluatePolicy(.deviceOwnerAuthentication, error: &error) {

            context.evaluatePolicy(
                .deviceOwnerAuthentication,
                localizedReason: "Confirm payment of ₹\(amount)"
            ) { success, _ in

                DispatchQueue.main.async {
                    if success {
                        print("✅ Payment successful: ₹\(amount)")
                        print("🎫 Seats booked:", seats.joined(separator: ", "))
                        onSuccess()
                    } else {
                        print("❌ Payment cancelled by user")
                        onFailure()
                    }
                }
            }

        } else {
            DispatchQueue.main.async {
                print("❌ Device authentication not available")
                onFailure()
            }
        }
    }
}
