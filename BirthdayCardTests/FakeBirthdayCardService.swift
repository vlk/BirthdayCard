//
//  FakeBirthdayCardService.swift
//  BirthdayCardTests
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import Foundation
import UIKit
@testable import BirthdayCard

// Keeps values in memory only
@Observable
class FakeBirthdayCardService: BirthdayCardService {
  var name: String
  var birthday: Date
  var birthdayImage: UIImage?
  
  init(name: String, birthday: Date) {
    self.name = name
    self.birthday = birthday
  }
}
