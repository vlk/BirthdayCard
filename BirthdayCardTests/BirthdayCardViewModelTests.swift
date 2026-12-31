//
//  BirthdayCardViewModelTests.swift
//  BirthdayCardTests
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import Foundation
import Testing
import UIKit
@testable import BirthdayCard

struct BirthdayCardViewModelTests {
  @Test(arguments: [
    (0, ImageResource._0, "MONTHS OLD!"),
    (1, ._1, "MONTH OLD!"),
    (2, ._2, "MONTHS OLD!"),
    (11, ._11, "MONTHS OLD!"),
    (12, ._1, "YEAR OLD!"),
    (24, ._2, "YEARS OLD!"),
    (13 * 12, ._12, "YEARS OLD!"), // image is limited to 12
  ])
  func age(monthsAgo: Int, image: ImageResource, text: String) throws {
    let birthday = try #require(Calendar.current.date(byAdding: .month, value: -monthsAgo, to: .now))
    let service = FakeBirthdayCardService(name: "Mia", birthday: birthday)
    let viewModel = BirthdayCardViewModel(service: service, theme: .green)
    
    #expect(viewModel.ageImage == image)
    #expect(viewModel.ageText == text)
  }
}
