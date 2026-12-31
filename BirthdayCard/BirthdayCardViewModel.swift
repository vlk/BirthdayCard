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
  
  var ageText: String {
    "Month Old".uppercased()
  }
}
