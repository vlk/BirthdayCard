//
//  BirthdayAge.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import Foundation

// Age in full months during the first year, in full years after that
enum BirthdayAge: Equatable {
  case months(Int)
  case years(Int)
  
  init(birthday: Date, now: Date = .now, calendar: Calendar = .current) {
    // Compare whole days, saved birthday may include time
    let age = calendar.dateComponents(
      [.year, .month],
      from: calendar.startOfDay(for: birthday),
      to: calendar.startOfDay(for: now)
    )
    if let years = age.year, years > 0 {
      self = .years(years)
    } else {
      self = .months(max(age.month ?? 0, 0))
    }
  }
}
