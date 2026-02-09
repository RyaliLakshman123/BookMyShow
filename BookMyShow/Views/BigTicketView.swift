//
//  BigTicketView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 21/01/26.
//

import SwiftUI

struct BigTicketView: View {
    
    let order: OrderDTO
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        ZStack {
            Color.black.opacity(0.7).ignoresSafeArea()
            
            ScrollView {
                VStack(spacing: 16) {
                    
                    // Top Bar
                    HStack {
                        Spacer()
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "xmark.circle.fill")
                                .font(.title)
                                .foregroundColor(.white)
                        }
                    }
                    
                    // Ticket Card
                    VStack(spacing: 16) {
                        
                        HStack(spacing: 12) {
                            AsyncImage(url: URL(string: order.posterUrl)) { img in
                                img.resizable()
                            } placeholder: {
                                Color.gray
                            }
                            .frame(width: 90, height: 130)
                            .cornerRadius(12)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text(order.movieName).font(.headline)
                                Text(order.language)
                                Text(order.showTime)
                                Text(order.theatre).font(.caption)
                            }
                            
                            Spacer()
                        }
                        
                        Divider()
                        
                        VStack(spacing: 8) {
                            Text(order.tickets)
                            Text(order.audi)
                                .font(.headline)
                        }
                        
                        Divider()
                        
                        Image(systemName: "qrcode")
                            .resizable()
                            .frame(width: 200, height: 200)
                        
                        Text("BOOKING ID: \(order.id.uppercased())")
                            .font(.caption)
                            .foregroundColor(.gray)
                        
                        Divider()
                        
                        VStack(alignment: .leading, spacing: 8) {
                            HStack {
                                Text("Total Amount")
                                Spacer()
                                Text("₹ 995.26")
                            }
                        }
                        
                    }
                    .padding()
                    .background(.white)
                    .cornerRadius(24)
                }
                .padding()
            }
        }
    }
}

