//
//  BirthdayCardService.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import Foundation
import UIKit

@Observable
class BirthdayCardService {
  
  var name: String = ""
  var birthday: Date = .now
  var birthdayImage: UIImage? = nil
}
