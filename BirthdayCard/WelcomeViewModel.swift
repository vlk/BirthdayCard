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
  var name: String = "" 
  var birthdayDate: Date = .now
  var image: UIImage? = nil

  init(name: String = "", birthdayDate: Date = .now, image: UIImage? = nil) {
    self.name = name
    self.birthdayDate = birthdayDate
    self.image = image
  }
  
  func canOpenCard() -> Bool {
    return !name.trimmingCharacters(in: .whitespaces).isEmpty
  }
}
