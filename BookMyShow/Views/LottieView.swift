//
//  LottieView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 15/01/26.
//

import SwiftUI
import Lottie

struct LottieView: UIViewRepresentable {

    let name: String

    func makeUIView(context: Context) -> UIView {
        let container = UIView()

        let animationView = LottieAnimationView(name: name)
        animationView.loopMode = .loop
        animationView.play()
        animationView.contentMode = .scaleAspectFit
        animationView.translatesAutoresizingMaskIntoConstraints = false

        container.addSubview(animationView)

        NSLayoutConstraint.activate([
            animationView.leadingAnchor.constraint(equalTo: container.leadingAnchor),
            animationView.trailingAnchor.constraint(equalTo: container.trailingAnchor),
            animationView.topAnchor.constraint(equalTo: container.topAnchor),
            animationView.bottomAnchor.constraint(equalTo: container.bottomAnchor)
        ])

        return container
    }

    func updateUIView(_ uiView: UIView, context: Context) {}
}

struct LottieTestView: View {
    var body: some View {
        VStack {
            Text("Lottie Test")
            LottieView(name: "Cycle")
                .frame(width: 200, height: 200)
                .border(Color.red)
        }
    }
}

#Preview {
    LottieTestView()
}
