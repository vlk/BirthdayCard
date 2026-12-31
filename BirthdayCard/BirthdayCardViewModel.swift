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
  
  var ageImageKey: String {
    switch age {
    case .months(let count): "\(count)"
    case .years(let count): "\(min(count, 12))" // We have images up to 12
    }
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
