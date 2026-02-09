//
//  SmallTicketView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 21/01/26.
//

import SwiftUI

struct SmallTicketView: View {
    
    let order: OrderDTO
    @Environment(\.dismiss) var dismiss
    @State private var showBigTicket = false

    var body: some View {
        ZStack {
            Color.black.opacity(0.25).ignoresSafeArea()
            
            VStack {
                Spacer()
                
                VStack(spacing: 16) {
                    
                    // Header
                    HStack {
                        Text(order.movieName)
                            .font(.headline)
                        
                        Spacer()
                        
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark")
                                .padding(8)
                                .background(Circle().stroke())
                        }
                    }
                    
                    HStack(spacing: 12) {
                        AsyncImage(url: URL(string: order.posterUrl)) { img in
                            img.resizable()
                        } placeholder: {
                            Color.gray
                        }
                        .frame(width: 80, height: 110)
                        .cornerRadius(10)
                        
                        VStack(alignment: .leading, spacing: 6) {
                            Text(order.language)
                            Text(order.showTime)
                                .font(.subheadline)
                            Text(order.theatre)
                                .font(.caption)
                                .foregroundColor(.gray)
                        }
                        
                        Spacer()
                    }
                    
                    Text("Tap to view ticket")
                        .font(.caption)
                        .foregroundColor(.gray)
                    
                }
                .padding()
                .background(.white)
                .cornerRadius(20)
                .padding()
                .onTapGesture {
                    showBigTicket = true
                }
            }
        }
        .navigationDestination(isPresented: $showBigTicket) {
            BigTicketView(order: order)
        }
    }
    
}
