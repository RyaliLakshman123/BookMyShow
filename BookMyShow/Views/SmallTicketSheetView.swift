//
//  SmallTicketPreviewView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 21/01/26.
//


import SwiftUI

struct SmallTicketSheetView: View {

    let order: OrderDTO
    @Environment(\.dismiss) var dismiss
    @State private var showBigTicket = false
    let filter = CIFilter.qrCodeGenerator()
    let context = CIContext()
    
    var body: some View {
        ZStack {
            VStack(spacing: 10) {

                // 🔝 TOP BAR (FIXED, NOT SCROLLING)
                HStack {
                    Spacer()

                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "bell.fill")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(.black)
                            .frame(width: 32, height: 32)
                            .background(Circle().stroke(Color.gray.opacity(0.4)))
                    }
                }
                .padding()
                .background(Color.white)

//                Divider()
               
                //  ONE SINGLE SCROLLVIEW FOR EVERYTHING BELOW
                ScrollView(showsIndicators: false) {
                    VStack(spacing: 0) {

                        // 🎟️ TICKET
                        ZStack {
                            SmallTicketCardView(order: order)

                            VStack(spacing: 12) {

                                // MOVIE INFO
                                HStack(spacing: 12) {
                                    AsyncImage(url: URL(string: order.posterUrl)) { img in
                                        img.resizable()
                                    } placeholder: {
                                        Color.gray.opacity(0.3)
                                    }
                                    .frame(width: 70, height: 100)
                                    .cornerRadius(8)

                                    VStack(alignment: .leading, spacing: 4) {
                                        Text(order.movieName)
                                            .font(.headline)

                                        Text("\(order.language), 2D")
                                            .foregroundColor(.gray)
                                            .font(.footnote)

                                        Text(order.showTime)
                                            .font(.footnote)

                                        Text(order.theatre)
                                            .font(.caption)
                                            .foregroundColor(.gray)
                                            .lineLimit(2)
                                    }

                                    Spacer()
                                }

                                Button {
                                    showBigTicket = true
                                } label: {
                                    Text("Tap for support, details & more actions")
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                        .padding(.vertical, 8)
                                        .frame(maxWidth: .infinity)
                                        .background(Color(.systemGray6))
                                        .cornerRadius(20)
                                }
                                .buttonStyle(.plain)

                                Divider()

                                // QR + DETAILS
                                HStack(spacing: 12) {
                                    Image(uiImage: generateQRCode(from: order.id))
                                        .interpolation(.none)
                                        .resizable()
                                        .frame(width: 110, height: 110)

                                    VStack(alignment: .leading, spacing: 6) {
                                        Text(order.tickets)
                                            .font(.headline)

                                        Text(order.audi)
                                            .foregroundColor(.gray)

                                        Text("BOOKING ID: \(order.id.uppercased())")
                                            .font(.footnote)
                                            .fontWeight(.bold)
                                    }

                                    Spacer()
                                }

                                Divider()
// where the below hstack text will directly calculate the price based on the movie price 
                                HStack {
                                    Text("Total Amount")
                                    Spacer()
                                    Text("₹ \(String(format: "%.2f", order.totalAmount ?? 0))").bold()
                                }
                            }
                            .padding()
                        }
                        .frame(height: 250)
                        .padding(.horizontal)
                        .padding(.top, 12)

                        // ✅ GAP LIKE BOOKMYSHOW
                        Spacer().frame(height: 72)

                        // 🎁 ADS / REWARDS / BANNERS (PART OF SAME SCROLL)
                        VStack(spacing: 20) {

                            Image("ad1")
                                .resizable()
                                .scaledToFill()
                                .frame(height: 180)
                                .clipped()
                                .cornerRadius(16)
                                .padding(.horizontal)

                            Image("ad3")
                                .resizable()
                                .scaledToFill()
                                .frame(height: 180)
                                .clipped()
                                .cornerRadius(16)
                                .padding(.horizontal)

                            Image("ad2")
                                .resizable()
                                .scaledToFill()
                                .frame(height: 180)
                                .clipped()
                                .cornerRadius(16)
                                .padding(.horizontal)

                            Image("logo")
                                .resizable()
                                .scaledToFit()
                                .frame(width: 180)
                                .padding(.top, 10)
                                .padding(.bottom, 30)
                        }
                        .padding(.top, 4)
                    }
                    .padding(.top, 40)
                }
            }
            .frame(height: UIScreen.main.bounds.height * 0.98)
            .background(Color(.systemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 28, style: .continuous))
        }
        .frame(maxHeight: .infinity, alignment: .bottom)
        .sheet(isPresented: $showBigTicket) {
            TicketDetailView(order: order)
                .presentationDetents([.large])
                .presentationCornerRadius(30)
                .presentationBackground(.clear)
        }
    }

    // MARK: - QR Generator
    func generateQRCode(from string: String) -> UIImage {
        let data = Data(string.utf8)
        filter.setValue(data, forKey: "inputMessage")

        if let outputImage = filter.outputImage {
            let scaled = outputImage.transformed(by: CGAffineTransform(scaleX: 12, y: 12))
            if let cgimg = context.createCGImage(scaled, from: scaled.extent) {
                return UIImage(cgImage: cgimg)
            }
        }
        return UIImage(systemName: "xmark.circle") ?? UIImage()
    }
}

//MARK: SmallTicketCardView
struct SmallTicketCardView: View {

    let order: OrderDTO

    var body: some View {
        GeometryReader { geo in
            ZStack {
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)

                Circle()
                    .frame(width: 36, height: 36)
                    .position(x: 0, y: geo.size.height / 2)
                    .blendMode(.destinationOut)

                Circle()
                    .frame(width: 36, height: 36)
                    .position(x: geo.size.width, y: geo.size.height / 2)
                    .blendMode(.destinationOut)
            }
            .compositingGroup()
        }
    }
}

#Preview {
    SmallTicketSheetView(order: OrderDTO(
        id: "ORDER_1",
        orderedOn: "19 Jan, 2026",
        movieName: "The Raja Saab",
        language: "Telugu",
        posterUrl: "https://image.tmdb.org/t/p/original/vRvoFaGZexSkUSbpzDKblkSY8Bz.jpg",
        showTime: "Mon, 19 Jan, 2026 | 10:00 PM",
        theatre: "PVR: Nexus (Formerly Forum), Koramangala",
        tickets: "4 tickets: PC - E4, E5, E6, E7",
        audi: "AUDI 4",
        status: "finished",
        statusMessage: "Hope you enjoyed the show!",
        totalAmount: 1000.00, ticketAmount: 2220, convenienceFee: 300, discount: 0
    ))
}

