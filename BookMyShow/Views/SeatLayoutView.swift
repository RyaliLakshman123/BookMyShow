//
//  SeatLayoutView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 16/01/26.
//


import SwiftUI

enum SeatState {
    case available
    case sold
    case bestseller
    case selected
}

struct SeatLayoutView: View {

    let movieTitle: String
    let theatreName: String
    let time: String
    let posterUrl: String
//    let seatCount: Int
    let initialSeatCount: Int
    @Environment(\.dismiss) var dismiss
    @EnvironmentObject var ordersStore: OrdersStore
    @StateObject private var storeKitManager = StoreKitManager()
//    @EnvironmentObject var tabRouter: TabRouter
    @State private var seatCount: Int = 2
    @State private var selectedSeats: Set<String> = []
    @State private var seatStates: [String: SeatState] = [:]
    @State private var showSeatCountSheet = false
    @State private var showConfirmation = false
//    @State private var showPaymentSheet = false
    @StateObject private var viewModel =
    SeatLayoutViewModel(seatPrice: 330) // example
//    @State private var navigateToTicket = false
//    @State private var createdOrder: OrderDTO?
//    @State private var goToProfileOrders = false
    @State private var showSuccessOverlay = false
    @State private var completedOrder: OrderDTO?
    
    // Price mapping for each section
    private let seatPrices: [String: Int] = [
        "M": 430,  // Recliner
        "L": 270, "K": 270, "J": 270, "H": 270, "G": 270,  // Prime
        "F": 230, "E": 230, "D": 230, "C": 230,  // Classic Plus
        "B": 210, "A": 210  // Classic
    ]
    
    // Calculate total price based on selected seats
    private var totalPrice: Int {
        var total = 0
        for seatId in selectedSeats {
            let row = String(seatId.prefix(1))
            if let price = seatPrices[row] {
                total += price
            }
        }
        return total
    }
    
    // Calculate discounted price (15% off for example)
    private var discountedPrice: Int {
        return Int(Double(totalPrice) * 0.85)
    }

    var body: some View {
        ZStack {
            // Base background
            Color(UIColor.systemBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 0) {

                // MARK: Header
                VStack(spacing: 0) {
                    HStack(spacing: 12) {
                        Button {
                            dismiss()
                        } label: {
                            Image(systemName: "chevron.left")
                                .font(.system(size: 18, weight: .medium))
                                .foregroundColor(.black)
                        }

                        VStack(alignment: .leading, spacing: 2) {
                            Text(movieTitle)
                                .font(.system(size: 17, weight: .semibold))
                                .foregroundColor(.black)

                            Text(theatreName)
                                .font(.system(size: 13))
                                .foregroundColor(.secondary)
                        }

                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.top, 10)
                    .padding(.bottom, 8)

                    HStack {
                        Text("Thu, 15 Jan")
                            .font(.system(size: 14))
                            .foregroundColor(.black)
                        
                        Spacer()
                        
                        Button {
                            showSeatCountSheet = true
                        } label: {
                            HStack(spacing: 4) {
                                Image(systemName: "pencil")
                                    .font(.system(size: 12, weight: .medium))
                                Text("\(seatCount) Tickets")
                                    .font(.system(size: 14, weight: .medium))
                            }
                            .foregroundColor(.red)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 8)

                    HStack {
                        Text(time)
                            .font(.system(size: 13, weight: .semibold))
                            .foregroundColor(.white)
                            .padding(.horizontal, 16)
                            .padding(.vertical, 9)
                            .background(Color.green)
                            .cornerRadius(4)

                        Spacer()
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 10)
                }
                .background(Color(UIColor.systemBackground))

                Divider()

                // MARK: Seats ScrollView
                ScrollView([.horizontal, .vertical], showsIndicators: false) {
                    VStack(alignment: .leading, spacing: 0) {
                        
                        // Recliner
                        seatSection(
                            title: "₹ 430 RECLINER ROWS",
                            rows: ["M"],
                            seatsPerRow: 17,
                            hasWheelchair: false
                        )
                        .padding(.top, 12)
                        
                        // Prime
                        seatSection(
                            title: "₹ 270 PRIME ROWS",
                            rows: ["L", "K", "J", "H", "G"],
                            seatsPerRow: 15,
                            hasWheelchair: true
                        )
                        .padding(.top, 16)
                        
                        // Classic Plus
                        seatSection(
                            title: "₹ 230 CLASSIC PLUS ROWS",
                            rows: ["F", "E", "D", "C"],
                            seatsPerRow: 15,
                            hasWheelchair: false
                        )
                        .padding(.top, 16)
                        
                        // Classic
                        seatSection(
                            title: "₹ 210 CLASSIC ROWS",
                            rows: ["B", "A"],
                            seatsPerRow: 17,
                            hasWheelchair: true
                        )
                        .padding(.top, 16)
                        
                        // Screen
                        VStack(spacing: 8) {
                            ZStack {
                                TrapezoidScreen()
                                    .fill(
                                        LinearGradient(
                                            colors: [
                                                Color.cyan.opacity(0.15),
                                                Color.blue.opacity(0.2),
                                                Color.cyan.opacity(0.25),
                                                Color.blue.opacity(0.2),
                                                Color.cyan.opacity(0.15)
                                            ],
                                            startPoint: .topLeading,
                                            endPoint: .bottomTrailing
                                        )
                                    )
                                    .frame(width: 620, height: 50)
                                
                                TrapezoidScreen()
                                    .stroke(
                                        Color.gray.opacity(0.5),
                                        lineWidth: 8
                                    )
                                    .frame(width: 620, height: 50)
                                
                                TrapezoidScreen()
                                    .stroke(
                                        LinearGradient(
                                            colors: [
                                                Color.white.opacity(0.3),
                                                Color.cyan.opacity(0.4),
                                                Color.white.opacity(0.3)
                                            ],
                                            startPoint: .leading,
                                            endPoint: .trailing
                                        ),
                                        lineWidth: 1
                                    )
                                    .frame(width: 615, height: 48)
                            }
                            .shadow(color: Color.blue.opacity(0.2), radius: 8, x: 0, y: 4)
                            .shadow(color: Color.cyan.opacity(0.15), radius: 12, x: 0, y: 6)
                            
                            Text("All eyes this way please!")
                                .font(.system(size: 16, weight: .bold))
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity, alignment: .center)
                        }
                        .padding(.top, 30)
                        .padding(.bottom, 20)
                        .frame(width: 700)
                    }
                    .frame(minWidth: 700)
                }
                .background(Color(UIColor.systemGroupedBackground))

                // MARK: Bottom Legend & Pay
                VStack(spacing: 0) {
                    HStack(spacing: 18) {
                        legendItem(color: .yellow, filled: true, text: "Bestseller", hasInfo: true)
                        legendItem(color: .green, filled: false, text: "Available", hasInfo: false)
                        legendItem(color: .green, filled: true, text: "Selected", hasInfo: false)
                        legendItem(color: .gray, filled: true, text: "Sold", hasInfo: false)
                    }
                    .padding(.vertical, 10)
                    .frame(maxWidth: .infinity)
                    .background(Color.white)
                    
                    if !selectedSeats.isEmpty {
                        Button {
                            Task {
                                let success = await storeKitManager.purchaseTicket(
                                    amount: Double(discountedPrice),
                                    seats: Array(selectedSeats)
                                )
                                
                                if success {
                                    // Create order
                                    let discount = Double(totalPrice - discountedPrice)
                                    
                                    let order = OrderDTO(
                                        id: UUID().uuidString.prefix(8).uppercased(),
                                        orderedOn: formatDate(Date()),
                                        movieName: movieTitle,
                                        language: "Telugu",
                                        posterUrl: posterUrl,
                                        showTime: time,
                                        theatre: theatreName,
                                        tickets: "\(selectedSeats.count) tickets: \(selectedSeats.sorted().joined(separator: ", "))",
                                        audi: "AUDI 4",
                                        status: "finished",
                                        statusMessage: "Enjoy the show!",
                                        totalAmount: Double(discountedPrice),
                                        ticketAmount: Double(totalPrice),
                                        convenienceFee: 0,
                                        discount: discount
                                    )
                                    
                                    ordersStore.orders.insert(order, at: 0)
                                    completedOrder = order
                                    showSuccessOverlay = true
                                }
                            }
                        } label: {
                            HStack(spacing: 8) {
                                Text("Pay ₹ \(discountedPrice)")
                                    .font(.system(size: 17, weight: .bold))
                                Text("₹\(totalPrice)")
                                    .font(.system(size: 15, weight: .medium))
                                    .strikethrough()
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 15)
                        }
                        .background(
                            LinearGradient(
                                colors: [Color(red: 0.93, green: 0.26, blue: 0.38), Color(red: 0.88, green: 0.22, blue: 0.34)],
                                startPoint: .top,
                                endPoint: .bottom
                            )
                        )
                        .cornerRadius(8)
                        .padding(.horizontal, 16)
                        .padding(.top, 8)
                        .padding(.bottom, 12)
                        .background(Color.white)
                        .transition(.move(edge: .bottom).combined(with: .opacity))
                    }
                }
            }
            
            // Success overlay on top
            if showSuccessOverlay, let order = completedOrder {
                BookingSuccessOverlay(
                    movieTitle: movieTitle,
                    seats: order.tickets,
                    totalAmount: String(format: "%.0f", order.totalAmount ?? 0),
                    onContinue: {
                        showSuccessOverlay = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            dismiss()
                        }
                    },
                    onViewTicket: {
                        showSuccessOverlay = false
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
                            dismiss()
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.8) {
                            NotificationCenter.default.post(
                                name: NSNotification.Name("NavigateToOrders"),
                                object: nil
                            )
                        }
                    }
                )
                .transition(.opacity.combined(with: .scale(scale: 0.9)))
                .animation(.spring(response: 0.4, dampingFraction: 0.8), value: showSuccessOverlay)
            }
        }
        .navigationBarHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .animation(.spring(response: 0.3, dampingFraction: 0.8), value: selectedSeats.count)
        .sheet(isPresented: $showSeatCountSheet) {
            SeatCountSheetView { newCount in
                seatCount = newCount
                selectedSeats.removeAll()
            }
        }
//        .sheet(isPresented: $showPaymentSheet) {
//            PaymentSheetView(
//                amount: discountedPrice,
//                totalAmount: totalPrice,
//                seats: Array(selectedSeats),
//                onConfirm: {
//                    paymentManager.authenticateAndPay(
//                        amount: discountedPrice,
//                        seats: Array(selectedSeats),
//                        onSuccess: {
//                            showPaymentSheet = false
//                            
//                            let discount = Double(totalPrice - discountedPrice)
//                            
//                            let order = OrderDTO(
//                                id: UUID().uuidString.prefix(8).uppercased(),
//                                orderedOn: formatDate(Date()),
//                                movieName: movieTitle,
//                                language: "Telugu",
//                                posterUrl: posterUrl,
//                                showTime: time,
//                                theatre: theatreName,
//                                tickets: "\(selectedSeats.count) tickets: \(selectedSeats.sorted().joined(separator: ", "))",
//                                audi: "AUDI 4",
//                                status: "finished",
//                                statusMessage: "Enjoy the show!",
//                                totalAmount: Double(discountedPrice),
//                                ticketAmount: Double(totalPrice),
//                                convenienceFee: 0,
//                                discount: discount
//                            )
//                            
//                            ordersStore.orders.insert(order, at: 0)
//                            completedOrder = order
//                            
//                            DispatchQueue.main.asyncAfter(deadline: .now() + 0.3) {
//                                showSuccessOverlay = true
//                            }
//                        },
//                        onFailure: {
//                            showPaymentSheet = false
//                            print("❌ Payment cancelled or failed")
//                        }
//                    )
//                }
//            )
//            .presentationDetents([.height(480)])
//            .presentationDragIndicator(.hidden)
//            .presentationCornerRadius(24)
//            .presentationBackground(Color.black.opacity(0.5))
//        }
        .onAppear {
            seatCount = initialSeatCount
            setupSeats()
        }
    }
    
    // MARK: - Date Formatter
    private func formatDate(_ date: Date) -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "dd MMM, yyyy 'at' hh:mm:ss a"
        return formatter.string(from: date)
    }
    
    // MARK: - Seat Section
    func seatSection(title: String, rows: [String], seatsPerRow: Int, hasWheelchair: Bool) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 12, weight: .medium))
                .foregroundColor(.secondary)
                .padding(.leading, 16)
                .padding(.bottom, 4)

            ForEach(rows, id: \.self) { row in
                HStack(spacing: 4) {
                    Text(row)
                        .font(.system(size: 12, weight: .medium))
                        .foregroundColor(.secondary)
                        .frame(width: 18, alignment: .center)
                    
                    HStack(spacing: 4) {
                        ForEach(1...seatsPerRow, id: \.self) { num in
                            let seatId = "\(row)\(String(format: "%02d", num))"
                            
                            if hasWheelchair && row == rows.last && num <= 2 {
                                wheelchairSeat(id: seatId)
                            } else {
                                seatButton(id: seatId)
                            }
                        }
                    }
                }
                .padding(.leading, 16)
            }
        }
    }

    // MARK: - Seat Button
    func seatButton(id: String) -> some View {
        let state = seatStates[id] ?? .available
        let isSelected = selectedSeats.contains(id)
        
        let backgroundColor: Color = {
            if isSelected {
                return Color.green
            }
            switch state {
            case .sold:
                return Color.gray.opacity(0.25)
            case .bestseller:
                return Color.yellow.opacity(0.75)
            case .available:
                return Color.clear
            case .selected:
                return Color.green
            }
        }()
        
        let textColor: Color = {
            if isSelected {
                return .white
            }
            if state == .sold {
                return .white
            }
            return Color.green
        }()
        
        let borderColor: Color = {
            if state == .sold {
                return Color.clear
            }
            return Color.green
        }()
        
        return Button {
            if state != .sold {
                // If clicking on already selected seat, deselect all
                if isSelected {
                    selectedSeats.removeAll()
                } else {
                    // Clear previous selection and select consecutive seats
                    selectedSeats.removeAll()
                    
                    // Get row letter and seat number
                    let row = String(id.prefix(1))
                    let seatNum = Int(id.filter { $0.isNumber }) ?? 0
                    
                    // Select consecutive seats starting from clicked seat
                    var seatsToSelect: [String] = []
                    for i in 0..<seatCount {
                        let nextSeatNum = seatNum + i
                        let nextSeatId = "\(row)\(String(format: "%02d", nextSeatNum))"
                        
                        // Check if seat exists and is available
                        if let nextState = seatStates[nextSeatId], nextState != .sold {
                            seatsToSelect.append(nextSeatId)
                        } else {
                            // If any seat in the range is sold, don't select any
                            break
                        }
                    }
                    
                    // Only select if we found enough available seats
                    if seatsToSelect.count == seatCount {
                        for seat in seatsToSelect {
                            selectedSeats.insert(seat)
                        }
                    }
                }
            }
        } label: {
            Text(id.filter { $0.isNumber })
                .font(.system(size: 9, weight: .medium))
                .frame(width: 28, height: 28)
                .background(backgroundColor)
                .foregroundColor(textColor)
                .overlay(
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(borderColor, lineWidth: 1.2)
                )
                .cornerRadius(3)
        }
        .disabled(state == .sold)
    }
    
    // MARK: - Wheelchair Seat
    func wheelchairSeat(id: String) -> some View {
        let state = seatStates[id] ?? .available
        let isSelected = selectedSeats.contains(id)
        
        return Button {
            if state != .sold {
                // If clicking on already selected seat, deselect all
                if isSelected {
                    selectedSeats.removeAll()
                } else {
                    // Clear previous selection and select consecutive seats
                    selectedSeats.removeAll()
                    
                    // Get row letter and seat number
                    let row = String(id.prefix(1))
                    let seatNum = Int(id.filter { $0.isNumber }) ?? 0
                    
                    // Select consecutive seats starting from clicked seat
                    var seatsToSelect: [String] = []
                    for i in 0..<seatCount {
                        let nextSeatNum = seatNum + i
                        let nextSeatId = "\(row)\(String(format: "%02d", nextSeatNum))"
                        
                        // Check if seat exists and is available
                        if let nextState = seatStates[nextSeatId], nextState != .sold {
                            seatsToSelect.append(nextSeatId)
                        } else {
                            // If any seat in the range is sold, don't select any
                            break
                        }
                    }
                    
                    // Only select if we found enough available seats
                    if seatsToSelect.count == seatCount {
                        for seat in seatsToSelect {
                            selectedSeats.insert(seat)
                        }
                    }
                }
            }
        } label: {
            Image(systemName: "figure.roll")
                .font(.system(size: 13, weight: .medium))
                .frame(width: 28, height: 28)
                .background(isSelected ? Color.green : Color.clear)
                .foregroundColor(isSelected ? .white : Color.green)
                .overlay(
                    RoundedRectangle(cornerRadius: 3)
                        .stroke(Color.green, lineWidth: 1.2)
                )
                .cornerRadius(3)
        }
        .disabled(state == .sold)
    }
    // MARK: - Legend Item
    func legendItem(color: Color, filled: Bool, text: String, hasInfo: Bool) -> some View {
        HStack(spacing: 4) {
            RoundedRectangle(cornerRadius: 2)
                .fill(filled ? color.opacity(0.75) : Color.clear)
                .overlay(
                    RoundedRectangle(cornerRadius: 2)
                        .stroke(filled ? Color.clear : color, lineWidth: 1.2)
                )
                .frame(width: 14, height: 14)

            Text(text)
                .font(.system(size: 10))
                .foregroundColor(.black)
            
            if hasInfo {
                Image(systemName: "info.circle")
                    .font(.system(size: 10))
                    .foregroundColor(.gray)
            }
        }
    }
    
    // MARK: - Setup Seats
    func setupSeats() {
        let allSections: [(rows: [String], count: Int)] = [
            (["M"], 17),  // Changed from 8 to 17 (Recliner)
            (["L", "K", "J", "H", "G"], 15),  // Changed from 14 to 15 (Prime)
            (["F", "E", "D", "C"], 15),  // Changed from 13 to 15 (Classic Plus)
            (["B", "A"], 17)  // Changed from 11 to 17 (Classic)
        ]
        
        for section in allSections {
            for row in section.rows {
                for num in 1...section.count {
                    let seatId = "\(row)\(String(format: "%02d", num))"
                    let rand = Int.random(in: 0...10)
                    
                    if rand <= 2 {
                        seatStates[seatId] = .sold
                    } else if rand <= 4 {
                        seatStates[seatId] = .bestseller
                    } else {
                        seatStates[seatId] = .available
                    }
                }
            }
        }
    }
}

// MARK: - Success Notification Overlay
struct BookingSuccessOverlay: View {
    let movieTitle: String
    let seats: String
    let totalAmount: String
    let onContinue: () -> Void
    let onViewTicket: () -> Void
    
    var body: some View {
        VStack(spacing: 0) {
            Spacer()
            
            VStack(spacing: 20) {
                // Success Icon
                ZStack {
                    Circle()
                        .fill(Color.green)
                        .frame(width: 80, height: 80)
                    
                    Image(systemName: "checkmark")
                        .font(.system(size: 40, weight: .bold))
                        .foregroundColor(.white)
                }
                .padding(.top, 30)
                
                VStack(spacing: 8) {
                    Text("Booking Confirmed!")
                        .font(.system(size: 24, weight: .bold))
                        .foregroundColor(.primary)
                    
                    Text(movieTitle)
                        .font(.system(size: 17, weight: .semibold))
                        .foregroundColor(.primary)
                    
                    Text(seats)
                        .font(.system(size: 15))
                        .foregroundColor(.secondary)
                    
                    Text("Amount Paid: ₹\(totalAmount)")
                        .font(.system(size: 16, weight: .semibold))
                        .foregroundColor(.green)
                        .padding(.top, 4)
                }
                
                VStack(spacing: 12) {
                    Button {
                        onViewTicket()
                    } label: {
                        Text("View Your Ticket")
                            .font(.system(size: 17, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(
                                LinearGradient(
                                    colors: [Color(red: 0.93, green: 0.26, blue: 0.38), Color(red: 0.88, green: 0.22, blue: 0.34)],
                                    startPoint: .top,
                                    endPoint: .bottom
                                )
                            )
                            .cornerRadius(12)
                    }
                    
                    Button {
                        onContinue()
                    } label: {
                        Text("Continue Browsing Movies")
                            .font(.system(size: 17, weight: .medium))
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 16)
                            .background(Color.gray)
                            .cornerRadius(12)
                    }
                }
                .padding(.top, 8)
                .padding(.bottom, 30)
            }
            .padding(.horizontal, 32)
            .background(
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color(UIColor.systemBackground))
                    .shadow(color: .black.opacity(0.3), radius: 20, y: 10)
            )
            .padding(.horizontal, 20)
            .padding(.bottom, 40)
        }
        .background(Color.clear) // No background overlay
    }
}

// MARK: - Trapezoid Theatre Screen Shape
struct TrapezoidScreen: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.width
        let height = rect.height
        
        // Cinema screen trapezoid - wider at top, narrower at bottom
        // Like viewing a movie screen from audience seats
        
        let topWidth: CGFloat = width * 0.75      // Top is wider
        let bottomWidth: CGFloat = width * 0.85    // Bottom is narrower
        let leftOffset = (width - topWidth) / 2
        let bottomLeftOffset = (width - bottomWidth) / 2
        
        // Start from bottom left
        path.move(to: CGPoint(x: bottomLeftOffset, y: height))
        
        // Line to top left
        path.addLine(to: CGPoint(x: leftOffset, y: 0))
        
        // Top edge (wider)
        path.addLine(to: CGPoint(x: leftOffset + topWidth, y: 0))
        
        // Line to bottom right
        path.addLine(to: CGPoint(x: bottomLeftOffset + bottomWidth, y: height))
        
        // Close path back to bottom left
        path.addLine(to: CGPoint(x: bottomLeftOffset, y: height))
        
        return path
    }
}


#Preview {
    SeatLayoutView(
        movieTitle: "The Raja Saab - (Telugu)",
        theatreName: "PVR: VR Bengaluru, Whitefield Road",
        time: "10:00 PM", posterUrl: "",
        initialSeatCount: 2
    )
    .environmentObject(OrdersStore())
}




