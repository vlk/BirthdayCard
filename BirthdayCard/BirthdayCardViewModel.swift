//
//  BirthdayCardViewModel.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import Foundation
import UIKit

@Observable class BirthdayCardViewModel {
  let theme: BirthdayViewTheme
  
  private let service: BirthdayCardService
  
  // Index is the number on the image
  private static let numberImages: [ImageResource] = [
    ._0, ._1, ._2, ._3, ._4, ._5, ._6, ._7, ._8, ._9, ._10, ._11, ._12
  ]
  
  init(service: BirthdayCardService, theme: BirthdayViewTheme) {
    self.service = service
    self.theme = theme
  }
  
  var image: UIImage? {
    get { service.birthdayImage }
    set { service.birthdayImage = newValue }
  }
  
  var nameText: String {
    "Today \(service.name) is".uppercased()
  }
  
  var ageImage: ImageResource {
    let count = switch age {
    case .months(let count), .years(let count): count
    }
    // We have images up to 12
    return Self.numberImages[min(count, Self.numberImages.count - 1)]
  }
  
  var ageText: String {
    switch age {
    case .months(let count): count == 1 ? "MONTH OLD!" : "MONTHS OLD!"
    case .years(let count): count == 1 ? "YEAR OLD!" : "YEARS OLD!"
    }
  }
  
  private var age: BirthdayAge {
    BirthdayAge(birthday: service.birthday)
  }
}
