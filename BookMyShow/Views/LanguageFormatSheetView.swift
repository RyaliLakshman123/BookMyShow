//
//  LanguageFormatSheetView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct LanguageFormatSheetView: View {

    let movieTitle: String
    @Environment(\.dismiss) var dismiss

    @State private var selectedLanguage = "Telugu"
    @State private var selectedFormat = "2D"

    let data: [String: [String]] = [
        "Hindi": ["2D", "4DX"],
        "Kannada": ["2D"],
        "Tamil": ["2D"],
        "Telugu": ["2D", "4DX"],
        "English": ["2D", "4DX"]
    ]

      var body: some View {
         VStack(spacing: 0) {

             // Drag handle
             Capsule()
                 .fill(Color.gray.opacity(0.4))
                 .frame(width: 40, height: 5)
                 .padding(.top, 8)
                 .padding(.bottom, 12)

             ScrollView {
                 VStack(alignment: .leading, spacing: 16) {

                     // Header
                     VStack(alignment: .leading, spacing: 8) {
                         Text(movieTitle)
                             .foregroundColor(.gray)

                         Text("Select language and format")
                             .font(.title3)
                             .fontWeight(.bold)
                     }
                     .padding(.horizontal)
                     .padding(.bottom, 8)

                     // Sections
                     ForEach(data.keys.sorted(), id: \.self) { lang in
                         VStack(alignment: .leading, spacing: 12) {

                             // Grey header strip (ONLY language title)
                             HStack {
                                 Text(lang.uppercased())
                                     .font(.caption)
                                     .foregroundColor(.gray)
                                     .padding(.horizontal)
                                     .padding(.vertical, 8)

                                 Spacer()
                             }
                             .background(Color(.systemGray6))

                             // Chips on white
                             HStack(spacing: 12) {
                                 ForEach(data[lang]!, id: \.self) { format in
                                     formatChip(language: lang, format: format)
                                 }
                             }
                             .padding(.horizontal)
                             .padding(.vertical, 12)
                         }
                     }

                     Spacer(minLength: 20)
                 }
             }
         }
         .background(Color(.systemBackground))
     }

    func formatChip(language: String, format: String) -> some View {
        let isSelected = selectedLanguage == language && selectedFormat == format

        return Button {
            selectedLanguage = language
            selectedFormat = format
        } label: {
            Text(format)
                .fontWeight(.semibold)
                .foregroundColor(isSelected ? .white : .red)
                .padding(.horizontal, 20)
                .padding(.vertical, 10)
                .background(
                    RoundedRectangle(cornerRadius: 20)
                        .fill(isSelected ? Color.red : Color.clear)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20)
                        .stroke(Color.gray.opacity(0.5))
                )
        }
    }
}



