//
//  FullCalendarView.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import SwiftUI

struct FullCalendarView: View {
    @ObservedObject var manager: CalendarManager

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(manager.dates) { item in
                    VStack(spacing: 4) {
                        Text(item.label)       .font(.caption)
                        Text(item.dayNumber)    .font(.title3).fontWeight(.bold)
                    }
                    .frame(width: 60, height: 80)
                    .background(manager.selectedDate == item.date ? Color.red : Color.white)
                    .foregroundColor(manager.selectedDate == item.date ? .white : .black)
                    .cornerRadius(12)
                    .onTapGesture {
                        withAnimation {
                            manager.selectedDate = item.date
                        }
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 8)
        }
        .background(Color(.systemBackground))
    }
}
