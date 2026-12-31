//
//  BirthdayViewTheme.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI

enum BirthdayViewTheme: String, CaseIterable {
  case green
  case yellow
  case blue
  
  var cameraIcon: Image {
    switch self {
    case .green:
      Image(.cameraIconGreen)
    case .yellow:
      Image(.cameraIconYellow)
    case .blue:
      Image(.cameraIconBlue)
    }
  }
  
  var placeholder: Image {
    switch self {
    case .green:
      Image(.defaultPlaceHolderGreen)
    case .yellow:
      Image(.defaultPlaceHolderYellow)
    case .blue:
      Image(.defaultPlaceHolderBlue)
    }
  }
  
  var backgroundImage: Image {
    switch self {
    case .green:
      Image(.bgFox)
    case .yellow:
      Image(.bgElephant)
    case .blue:
      Image(.bgPelican)
    }
  }
  
  var backgroundColor: Color {
    switch self {
    case .green:
        .bgGreen
    case .yellow:
        .bgYellow
    case .blue:
        .bgBlue
    }
  }
  
  var ringColor: Color {
    switch self {
    case .green:
        .ringGreen
    case .yellow:
        .ringYellow
    case .blue:
        .ringBlue
    }
  }
}

extension BirthdayViewTheme {
  static func randomTheme() -> BirthdayViewTheme {
    allCases.randomElement() ?? .blue
  }
}
