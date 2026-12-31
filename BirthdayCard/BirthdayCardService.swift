//
//  BirthdayCardService.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import Foundation
import UIKit
import os

// Source of truth for the application state.
// Loads values when created and stores them on every update:
// name and birthday in UserDefaults, photo as a file on disk.
@Observable
class BirthdayCardService {
  
  var name: String {
    didSet { defaults.set(name, forKey: Keys.name) }
  }
  
  var birthday: Date {
    didSet { defaults.set(birthday, forKey: Keys.birthday) }
  }
  
  var birthdayImage: UIImage? {
    didSet { saveImage() }
  }
  
  private let defaults: UserDefaults
  private let imageURL: URL
  
  init(
    defaults: UserDefaults = .standard,
    imageURL: URL = .applicationSupportDirectory.appending(path: "BirthdayPhoto.jpg")
  ) {
    self.defaults = defaults
    self.imageURL = imageURL
    name = defaults.string(forKey: Keys.name) ?? ""
    if let storedBirthday = defaults.object(forKey: Keys.birthday) as? Date {
      birthday = storedBirthday
    } else {
      // Store the default too, otherwise it would change to a new date every day
      let today = Date.now
      birthday = today
      defaults.set(today, forKey: Keys.birthday)
    }
    _birthdayImage = UIImage(contentsOfFile: imageURL.path(percentEncoded: false))
  }
}

private extension BirthdayCardService {
  enum Keys {
    static let name = "name"
    static let birthday = "birthday"
  }
  
  func saveImage() {
    let fileManager = FileManager.default
    do {
      if let data = birthdayImage?.jpegData(compressionQuality: 0.9) {
        // Application Support directory does not exist by default
        try fileManager.createDirectory(
          at: imageURL.deletingLastPathComponent(),
          withIntermediateDirectories: true
        )
        try data.write(to: imageURL, options: .atomic)
      } else if fileManager.fileExists(atPath: imageURL.path(percentEncoded: false)) {
        try fileManager.removeItem(at: imageURL)
      }
    } catch {
      Logger().error("Failed to save birthday photo: \(error)")
    }
  }
}
