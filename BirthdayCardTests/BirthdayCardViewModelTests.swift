//
//  BirthdayCardViewModelTests.swift
//  BirthdayCardTests
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import Foundation
import Testing
@testable import BirthdayCard

struct BirthdayCardViewModelTests {
  @Test(arguments: [
    (0, "0", "MONTHS OLD!"),
    (1, "1", "MONTH OLD!"),
    (2, "2", "MONTHS OLD!"),
    (11, "11", "MONTHS OLD!"),
    (12, "1", "YEAR OLD!"),
    (24, "2", "YEARS OLD!"),
    (13 * 12, "12", "YEARS OLD!"), // image is limited to 12
  ])
  func age(monthsAgo: Int, imageKey: String, text: String) throws {
    let birthday = try #require(Calendar.current.date(byAdding: .month, value: -monthsAgo, to: .now))
    let service = FakeBirthdayCardService(name: "Mia", birthday: birthday)
    let viewModel = BirthdayCardViewModel(service: service, theme: .green)
    
    #expect(viewModel.ageImageKey == imageKey)
    #expect(viewModel.ageText == text)
  }
}
