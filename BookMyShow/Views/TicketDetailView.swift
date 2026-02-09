//
//  TicketDetailView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 21/01/26.
//

import SwiftUI
import CoreImage.CIFilterBuiltins

struct TicketDetailView: View {

    let order: OrderDTO
    @Environment(\.dismiss) var dismiss
    @State private var showShareSheet = false
    let context = CIContext()
    let filter = CIFilter.qrCodeGenerator()
    @State private var ticketImage: UIImage?
    @State private var shareItems: [Any] = []
    @State private var posterImage: UIImage?
    @State private var showShareOptions = false
    
    var body: some View {
        ZStack {
            // Dark blurred background
            Color.black.opacity(0.6)
                .ignoresSafeArea()

            VStack(spacing: 0) {
                Spacer(minLength: 20)

                // TOP BAR
                HStack {
                    Button {
                           showShareOptions = true
                       } label: {
                           Image(systemName: "square.and.arrow.up")
                               .font(.system(size: 16, weight: .semibold))
                       }
                    Text("SHARE YOUR TICKET")
                        .font(.system(size: 14, weight: .semibold))
//                    Spacer()
                    Button {
                        dismiss()
                    } label: {
                        Image(systemName: "xmark")
                            .foregroundColor(.white)
                            .padding(10)
                            .background(Circle().stroke(Color.white.opacity(0.5)))
                    }
                }
                .foregroundColor(.white)
                .padding(.horizontal)
                .padding(.bottom, 8)

                // TICKET CARD
                ZStack {
                    TicketCutView()
                        .shadow(color: .black.opacity(0.35), radius: 35, y: -12)

                    ScrollView(showsIndicators: false) {
                        VStack(spacing: 16) {

                            // MOVIE INFO
                            HStack(spacing: 12) {
                                ZStack {
                                    if let posterImage {
                                        Image(uiImage: posterImage)
                                            .resizable()
                                            .scaledToFill()
                                    } else {
                                        Color.gray.opacity(0.3)
                                    }
                                }
                                .frame(width: 70, height: 100)
                                .cornerRadius(10)
                                .clipped()

                                VStack(alignment: .leading, spacing: 6) {
                                    Text(order.movieName)
                                        .font(.headline)

                                    Text("\(order.language), 2D")
                                        .foregroundColor(.gray)

                                    Text(order.showTime)
                                        .font(.subheadline)

                                    Text(order.theatre)
                                        .font(.footnote)
                                        .foregroundColor(.gray)
                                        .lineLimit(2)
                                }

                                Spacer()
                            }

                            // TAP TO HIDE
                            Button {
                               dismiss()
                            } label: {
                                Text("Tap to hide details")
                                    .font(.footnote)
                                    .padding(.vertical, 10)
                                    .frame(maxWidth: .infinity)
                                    .background(Color(.systemGray6))
                                    .cornerRadius(20)
                            }
                            .buttonStyle(.plain)

                            // SEAT INFO
                            VStack(spacing: 4) {
                                Text(order.tickets)
                                    .font(.headline)

                                Text(order.audi)
                                    .foregroundColor(.gray)
                            }

                            Divider()

                            // QR CODE
                            Image(uiImage: generateQRCode(from: order.id))
                                .interpolation(.none)
                                .resizable()
                                .frame(width: 200, height: 200)

                            Text("BOOKING ID: \(order.id.uppercased())")
                                .font(.footnote)
                                .fontWeight(.bold)

                            Divider()

                            Text("Cancellation not available for this venue")
                                .foregroundColor(.gray)
                                .font(.footnote)

                            VStack(spacing: 6) {
                                Image(systemName: "phone")
                                Text("Contact support")
                                    .font(.footnote)
                            }
                            .foregroundColor(.gray)

                            Divider()

                            // PRICE BREAKUP (STATIC FOR NOW)
                            VStack(spacing: 10) {
                                // PRICE BREAKUP
                                VStack(spacing: 10) {
                                    priceRow("Total Amount", "₹ \(String(format: "%.2f", order.totalAmount ?? 0))", bold: true)
                                    priceRow("Ticket(s) price", "₹ \(String(format: "%.2f", order.ticketAmount ?? 0))")
                                    priceRow("Convenience fee", "₹ \(String(format: "%.2f", order.convenienceFee ?? 0))")
                                    priceRow("Discount", "- ₹ \(String(format: "%.2f", order.discount ?? 0))")
                                }
                            }
                        }
                        .padding(20)
                    }
                }
                .frame(height: UIScreen.main.bounds.height * 0.85)
                .padding(.horizontal)
            }
        }
        .navigationBarBackButtonHidden(true)
        .toolbar(.hidden, for: .tabBar)
        .sheet(isPresented: $showShareSheet) {
            ShareSheet(items: shareItems)
        }
        .confirmationDialog(
            "Ticket Options",
            isPresented: $showShareOptions,
            titleVisibility: .visible
        ) {
            Button("Share Ticket") {
                shareTicketPDF()
            }

            Button("Download Ticket") {
                downloadTicketPDF()
            }

            Button("Cancel", role: .cancel) {}
        }
        .onAppear {
            loadPosterImage()
        }
    }
    func downloadTicketPDF() {
        guard let pdfURL = generateTicketPDF() else { return }

        let documents = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let destination = documents.appendingPathComponent(pdfURL.lastPathComponent)

        try? FileManager.default.removeItem(at: destination)
        try? FileManager.default.copyItem(at: pdfURL, to: destination)

        shareItems = [destination]
        showShareSheet = true
    }
    func loadPosterImage() {
        guard let url = URL(string: order.posterUrl) else { return }

        URLSession.shared.dataTask(with: url) { data, _, _ in
            if let data = data, let image = UIImage(data: data) {
                DispatchQueue.main.async {
                    posterImage = image
                }
            }
        }.resume()
    }
    var shareText: String {
        """
        🎬 \(order.movieName)
        🕒 \(order.showTime)
        📍 \(order.theatre)
        🎟️ \(order.tickets)
        💰 Total Paid: ₹ \(order.totalAmount)
        🆔 Booking ID: \(order.id.uppercased())

        Booked via BookMyShow
        """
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

    // MARK: - Price Row
    func priceRow(_ left: String, _ right: String, bold: Bool = false) -> some View {
        HStack {
            Text(left)
            Spacer()
            Text(right)
                .fontWeight(bold ? .bold : .regular)
        }
        .font(.system(size: 15))
    }
    
    //MARK: ticketShareView
    @ViewBuilder
    func ticketShareView() -> some View {
        ZStack {
            TicketCutView()

            VStack(spacing: 16) {

                // MOVIE INFO
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: order.posterUrl)) { img in
                        img.resizable()
                    } placeholder: {
                        Color.gray.opacity(0.3)
                    }
                    .frame(width: 70, height: 100)
                    .cornerRadius(10)

                    VStack(alignment: .leading, spacing: 6) {
                        Text(order.movieName).font(.headline)
                        Text("\(order.language), 2D").foregroundColor(.gray)
                        Text(order.showTime).font(.subheadline)
                        Text(order.theatre)
                            .font(.footnote)
                            .foregroundColor(.gray)
                            .lineLimit(2)
                    }

                    Spacer()
                }

                Divider()

                Text(order.tickets).font(.headline)
                Text(order.audi).foregroundColor(.gray)

                Image(uiImage: generateQRCode(from: order.id))
                    .interpolation(.none)
                    .resizable()
                    .frame(width: 160, height: 160)

                Text("BOOKING ID: \(order.id.uppercased())")
                    .font(.footnote)
                    .fontWeight(.bold)
            }
            .padding(20)
        }
        .frame(width: 340) // important for clean image
        .background(Color.white)
    }
    func renderTicketImage() {
        let renderer = ImageRenderer(content: ticketShareView())

        renderer.scale = UIScreen.main.scale

        if let image = renderer.uiImage {
            ticketImage = image
            showShareSheet = true
        }
    }
    //MARK: ticketPDFView
    @ViewBuilder
    func ticketPDFView() -> some View {
        VStack(spacing: 14) {

            // MOVIE INFO
            HStack(spacing: 12) {
                ZStack {
                    if let posterImage {
                        Image(uiImage: posterImage)
                            .resizable()
                            .scaledToFill()
                    } else {
                        Color.gray.opacity(0.3)
                    }
                }
                .frame(width: 50, height: 75)
                .cornerRadius(8)
                .clipped()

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

            Divider()

            // QR + DETAILS
            HStack(spacing: 12) {
                Image(uiImage: generateQRCode(from: order.id))
                    .interpolation(.none)
                    .resizable()
                    .frame(width: 100, height: 100)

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

            HStack {
                Text("Total Amount")
                Spacer()
                Text("₹ \(String(format: "%.2f", order.totalAmount ?? 0))").bold()
            }
        }
        .padding(16)
        .background(Color.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .frame(width: 340) //  ticket-sized PDF
    }
    func generateTicketPDF() -> URL? {

        let renderer = ImageRenderer(content: ticketPDFView())
        renderer.scale = 3   // sharp PDF

        guard let image = renderer.uiImage else { return nil }

        let fileName = "\(order.movieName.replacingOccurrences(of: " ", with: "_"))_Ticket.pdf"

        let pdfURL = FileManager.default.temporaryDirectory
            .appendingPathComponent(fileName)

        let pageRect = CGRect(origin: .zero, size: image.size)

        let pdfRenderer = UIGraphicsPDFRenderer(bounds: pageRect)

        do {
            try pdfRenderer.writePDF(to: pdfURL) { context in
                context.beginPage()
                image.draw(in: pageRect)
            }
            return pdfURL
        } catch {
            print("PDF generation failed")
            return nil
        }
    }
    func shareTicketPDF() {
        if let pdfURL = generateTicketPDF() {
            shareItems = [pdfURL]
            showShareSheet = true
        }
    }
}

#Preview {
    TicketDetailView(order: OrderDTO(
        id: "WMW26JX",
        orderedOn: "",
        movieName: "Baahubali: The Epic",
        language: "Telugu",
        posterUrl: "https://image.tmdb.org/t/p/w500/7TSIiZLDGA9hbBA6MdGa3krO7he.jpg",
        showTime: "Fri, 31 Oct | 09:30 PM",
        theatre: "Urvashi Cinema",
        tickets: "5 tickets: SL - 04, 05, 06, 07, 08",
        audi: "AUDI 4",
        status: "finished",
        statusMessage: "",
        totalAmount: 1000.00, ticketAmount: 2220, convenienceFee: 300, discount: 0
    ))
}


//MARK: TicketShape
struct TicketShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()

        let cornerRadius: CGFloat = 24
        let cutRadius: CGFloat = 20

        // Main rounded rect
        path.addRoundedRect(
            in: rect,
            cornerSize: CGSize(width: cornerRadius, height: cornerRadius)
        )

        // Left half cut (circle center is outside the rect)
        let leftCut = CGRect(
            x: -cutRadius,
            y: rect.midY - cutRadius,
            width: cutRadius * 2,
            height: cutRadius * 2
        )

        // Right half cut
        let rightCut = CGRect(
            x: rect.maxX - cutRadius,
            y: rect.midY - cutRadius,
            width: cutRadius * 2,
            height: cutRadius * 2
        )

        path.addEllipse(in: leftCut)
        path.addEllipse(in: rightCut)

        return path
    }
}

//MARK: TicketCutView
struct TicketCutView: View {
    var body: some View {
        GeometryReader { geo in
            ZStack {
                // Base ticket
                RoundedRectangle(cornerRadius: 24)
                    .fill(Color.white)

                // LEFT CUT
                Circle()
                    .frame(width: 40, height: 40)
                    .position(x: 0, y: geo.size.height / 2)
                    .blendMode(.destinationOut)

                // RIGHT CUT
                Circle()
                    .frame(width: 40, height: 40)
                    .position(x: geo.size.width, y: geo.size.height / 2)
                    .blendMode(.destinationOut)
            }
            .compositingGroup() //  REQUIRED for cutout to work
        }
    }
}

//MARK: ShareSheet
struct ShareSheet: UIViewControllerRepresentable {

    let items: [Any]

    func makeUIViewController(context: Context) -> UIActivityViewController {
        UIActivityViewController(activityItems: items, applicationActivities: nil)
    }

    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

//Inside a View:
//    •    ✅ var body
//    •    ✅ computed properties (var shareText)
//    •    ✅ helper functions (func generateQRCode)
//
//❌ Never put computed properties:
//    •    inside body
//    •    inside ZStack, VStack, etc.
