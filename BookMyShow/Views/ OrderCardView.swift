//
//   OrderCardView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 20/01/26.
//

import SwiftUI

struct OrderCardView: View {
    
    let order: OrderDTO
    
    var body: some View {
        VStack(spacing: 0) {
            
            // Ordered on
            HStack {
                Text("Ordered on: \(order.orderedOn)")
                    .font(.system(size: 13))
                    .foregroundColor(.gray)
                Spacer()
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(Color(.systemGray6))
            
            VStack(spacing: 12) {
                
                HStack(alignment: .top, spacing: 12) {
                    
                    // Poster
                    AsyncImage(url: URL(string: order.posterUrl)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 70, height: 100)
                    .cornerRadius(8)
                    .clipped()
                    
                    VStack(alignment: .leading, spacing: 4) {
                        
                        HStack {
                            Text(order.movieName)
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.black)  
                            
                            Spacer()
                            
                            Text("M-Ticket")
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.gray)
                        }
                        
                        Text(order.language)
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                        
                        Text(order.showTime)
                            .font(.system(size: 14, weight: .medium))
                            .foregroundColor(.black)
                        
                        Text(order.theatre)
                            .font(.system(size: 13))
                            .foregroundColor(.gray)
                        
                        HStack {
                            Text(order.tickets)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.black)
                            
                            Spacer()
                            
                            Text(order.audi)
                                .font(.system(size: 13, weight: .medium))
                                .foregroundColor(.black)
                        }
                    }
                }
                
                // Status Badge + Message
                HStack(spacing: 12) {
                    // Status badge
                    Text(order.status.uppercased())
                        .font(.system(size: 11, weight: .bold))
                        .foregroundColor(.white)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 6)
                        .background(order.status.lowercased() == "failed" ? Color.red : Color.gray)
                        .cornerRadius(4)
                    
                    // Status message
                    Text(order.statusMessage)
                        .font(.system(size: 13))
                        .foregroundColor(.gray)
                    
                    Spacer()
                }
            }
            .padding(12)
            .background(Color.white)
        }
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.05), radius: 6, x: 0, y: 3)
    }
}
