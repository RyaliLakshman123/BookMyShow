//
//  SeatCountSheetView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 15/01/26.
//


import SwiftUI

struct SeatCountSheetView: View {

    let onConfirm: (Int) -> Void   // callback to parent
    @Environment(\.dismiss) var dismiss
    @State private var selectedSeats: Int = 2
    @State private var selectedSeatCount = 2
    
    var body: some View {
        VStack(spacing: 0) {

            // Drag indicator
            Capsule()
                .fill(Color.gray.opacity(0.4))
                .frame(width: 40, height: 5)
                .padding(.top, 8)

            // Title
            Text("How many seats?")
                .font(.title2)
                .fontWeight(.bold)
                .padding(.top, 12)

            // LOTTIE
            LottieView(name: animationName(for: selectedSeats))
                .id(animationName(for: selectedSeats))
                .frame(width: 220, height: 160)
                .scaleEffect(0.9)
                .padding(.vertical, 8)

            // Numbers selector
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 16) {
                    ForEach(1...10, id: \.self) { num in
                        Button {
                            selectedSeats = num
                        } label: {
                            Text("\(num)")
                                .font(.system(size: 18, weight: .semibold))
                                .frame(width: 44, height: 44)
                                .background(
                                    Circle()
                                        .fill(selectedSeats == num ? Color.red : Color.clear)
                                )
                                .overlay(
                                    Circle()
                                        .stroke(Color.gray.opacity(0.3))
                                )
                                .foregroundColor(selectedSeats == num ? .white : .black)
                        }
                    }
                }
                .padding(.horizontal, 24)
            }
            .padding(.vertical, 12)

            Divider()

            // Price row
            HStack {
                priceBox(title: "PRIME ROWS", price: "₹310")
                priceBox(title: "CLASSIC PLUS", price: "₹270")
                priceBox(title: "CLASSIC", price: "₹250")
            }
            .padding(.vertical, 12)
            .padding(.horizontal)

            // Bestseller info
            HStack(spacing: 8) {
                RoundedRectangle(cornerRadius: 4)
                    .fill(Color.yellow)
                    .frame(width: 14, height: 14)

                Text("Book the Bestseller Seats in this cinema at no extra cost!")
                    .font(.footnote)
                    .foregroundColor(.gray)

                Spacer()
            }
            .padding(.horizontal)
            .padding(.top, 6)

            Spacer()

            // Select seats button
            Button {
                let count = selectedSeats

                dismiss()   // close sheet first

                DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                    onConfirm(count)   // tell ShowtimesView to navigate
                }
            } label: {
                Text("Select seats")
                    .font(.headline)
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.red)
                    .cornerRadius(12)
                    .padding(.horizontal)
            }
            .padding(.bottom, 20)
        }
        .presentationDetents([.height(520)])
//        .presentationDragIndicator(.visible)
  }

    // MARK: - Price Box
    func priceBox(title: String, price: String) -> some View {
        VStack(spacing: 4) {
            Text(title)
                .font(.caption)
                .foregroundColor(.gray)

            Text(price)
                .font(.headline)

            Text("AVAILABLE")
                .font(.caption2)
                .foregroundColor(.green)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Animation switch
    func animationName(for seats: Int) -> String {
        switch seats {
        case 1: return "Cycle"
        case 2: return "Scooter"
        case 3: return "Auto"
        case 4: return "4seater"
        case 5: return "5seater"
        case 6: return "6seater"
        case 7: return "7seater"
        case 8: return "8seater"
        case 9: return "9seater"
        case 10: return "10seater"
        default: return "Cycle"
        }
    }
}


//#Preview {
//    SeatCountSheetView()
//}
