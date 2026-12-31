//
//  BirthdayCardService.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import Foundation
import Observation
import UIKit

// Source of truth for the application state.
// Implementations must be @Observable, so views update when values change.
protocol BirthdayCardService: AnyObject, Observable {
  var name: String { get set }
  var birthday: Date { get set }
  var birthdayImage: UIImage? { get set }
}
