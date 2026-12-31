//
//  WelcomeViewModel.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import Foundation
import SwiftUI 
import UIKit

@Observable 
class WelcomeViewModel {
  // Application state lives in the service, the view model only forwards it
  private let service: BirthdayCardService
  
  var name: String {
    get { service.name }
    set { service.name = newValue }
  }
  
  var birthdayDate: Date {
    get { service.birthday }
    set { service.birthday = newValue }
  }
  
  var image: UIImage? {
    get { service.birthdayImage }
    set { service.birthdayImage = newValue }
  }

  init(service: BirthdayCardService) {
    self.service = service
  }
  
  func canOpenCard() -> Bool {
    return !name.trimmingCharacters(in: .whitespaces).isEmpty
  }
  
  func makeBirthdayCardViewModel(theme: BirthdayViewTheme) -> BirthdayCardViewModel {
    BirthdayCardViewModel(service: service, theme: theme)
  }
}
