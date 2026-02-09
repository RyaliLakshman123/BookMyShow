//
//  CalendarManager.swift
//  BookMyShow
//
//  Created by Sameer Nikhil on 12/01/26.
//

import Foundation
import Combine
import SwiftUI

class CalendarManager: ObservableObject {
    @Published var dates: [CalendarDate] = []
    @Published var selectedDate: Date = Date()

    init() {
        generateNext7Days()
    }

    func generateNext7Days() {
        let calendar = Calendar.current
        let today = Date()

        dates = (0..<7).map { offset in
            let newDate = calendar.date(byAdding: .day, value: offset, to: today)!
            let weekDay = calendar.shortWeekdaySymbols[calendar.component(.weekday, from: newDate) - 1]
            let dayNum = calendar.component(.day, from: newDate)

            return CalendarDate(
                date: newDate,
                label: weekDay.uppercased(),
                dayNumber: "\(dayNum)"
            )
        }
    }
}
