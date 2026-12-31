//
//  BirthdayAgeTests.swift
//  BirthdayCardTests
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import Foundation
import Testing
@testable import BirthdayCard

struct BirthdayAgeTests {
  private let calendar: Calendar = {
    var calendar = Calendar(identifier: .gregorian)
    calendar.timeZone = .gmt
    return calendar
  }()
  
  @Test(arguments: [
    ("2026-12-15T00:00:00Z", BirthdayAge.months(0)), // born today
    ("2026-11-16T00:00:00Z", .months(0)), // a day before the first month
    ("2026-11-15T00:00:00Z", .months(1)),
    ("2025-12-16T00:00:00Z", .months(11)), // a day before the first birthday
    ("2025-12-15T00:00:00Z", .years(1)),
    ("2024-12-16T00:00:00Z", .years(1)), // a day before the second birthday
    ("2024-12-15T00:00:00Z", .years(2)),
    ("2013-12-15T00:00:00Z", .years(13)),
  ])
  func age(birthday: String, expected: BirthdayAge) throws {
    #expect(try age(from: birthday, to: "2026-12-15T10:00:00Z") == expected)
  }
  
  @Test func ignoresTimeOfDay() throws {
    #expect(try age(from: "2026-11-15T18:00:00Z", to: "2026-12-15T10:00:00Z") == .months(1))
    #expect(try age(from: "2025-12-15T18:00:00Z", to: "2026-12-15T10:00:00Z") == .years(1))
  }
  
  @Test func futureBirthdayIsZeroMonths() throws {
    #expect(try age(from: "2027-03-15T00:00:00Z", to: "2026-12-15T10:00:00Z") == .months(0))
  }
  
  private func age(from birthday: String, to now: String) throws -> BirthdayAge {
    BirthdayAge(
      birthday: try Date(birthday, strategy: .iso8601),
      now: try Date(now, strategy: .iso8601),
      calendar: calendar
    )
  }
}
