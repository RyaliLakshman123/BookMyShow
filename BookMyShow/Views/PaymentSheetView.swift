//
//  PaymentSheetView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 17/01/26.
//

import SwiftUI

struct PaymentSheetView: View {
    @Environment(\.dismiss) var dismiss
    
    let amount: Int
    let totalAmount: Int
    let seats: [String]
    let onConfirm: () -> Void
    
    @State private var isProcessing = false
    
    var body: some View {
        VStack {
            Spacer()
            
            VStack(spacing: 0) {
                // MARK: Header
                HStack {
                    Text("App Store")
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Button {
                        dismiss()
                    } label: {
                        ZStack {
                            Circle()
                                .fill(Color.white.opacity(0.15))
                                .frame(width: 30, height: 30)
                            
                            Image(systemName: "xmark")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                        }
                    }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
                .padding(.bottom, 20)
                
                // MARK: App Card
                VStack(spacing: 0) {
                    HStack(spacing: 16) {
                        RoundedRectangle(cornerRadius: 18)
                            .fill(Color.red)
                            .frame(width: 72, height: 72)
                            .overlay(
                                Image("book")
                                    .resizable()
                                    .cornerRadius(18)
                            )
                        
                        VStack(alignment: .leading, spacing: 4) {
                            Text("BookMyShow")
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.white)
                            
                            Text("Movie Booking")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                            
                            Text("App")
                                .font(.system(size: 13))
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                    }
                    .padding(20)
                    
                    Divider()
                        .background(Color.white.opacity(0.15))
                    
                    Text("Account: adrenoxshaark@gmail.com")
                        .font(.system(size: 13))
                        .foregroundColor(.white.opacity(0.6))
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 16)
                }
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(Color.white.opacity(0.1))
                )
                .padding(.horizontal, 20)
                
                Spacer()
                    .frame(height: 40)
                
                // MARK: FaceID Area
                if isProcessing {
                    VStack(spacing: 16) {
                        ProgressView()
                            .progressViewStyle(.circular)
                            .tint(.white)
                            .scaleEffect(1.5)
                        
                        Text("Processing...")
                            .font(.system(size: 15))
                            .foregroundColor(.white.opacity(0.8))
                    }
                    .padding(.bottom, 40)
                } else {
                    VStack(spacing: 12) {
                        ZStack {
                            Circle()
                                .stroke(Color.blue, lineWidth: 2.5)
                                .frame(width: 64, height: 64)
                            
                            Image(systemName: "faceid")
                                .font(.system(size: 32))
                                .foregroundColor(.blue)
                        }
                        
                        Text("Tap to Pay")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.white)
                    }
                    .padding(.bottom, 40)
                    .onTapGesture {
                        isProcessing = true
                        onConfirm()
                    }
                }
            }
            .frame(maxWidth: .infinity)
            .frame(height: 420)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(
                        LinearGradient(
                            colors: [
                                Color(red: 0.15, green: 0.15, blue: 0.15),
                                Color(red: 0.1, green: 0.1, blue: 0.1)
                            ],
                            startPoint: .top,
                            endPoint: .bottom
                        )
                    )
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24)
                    .stroke(Color.white.opacity(0.1), lineWidth: 1)
            )
            .padding(.bottom, 0)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.clear)
        .onAppear {
            // Automatically trigger Face ID when sheet appears
            // User must double-click side button to confirm
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                isProcessing = true
                onConfirm()
            }
        }
    }
}

#Preview {
    PaymentSheetView(
        amount: 391,
        totalAmount: 460,
        seats: ["H10", "H11"],
        onConfirm: {}
    )
}
