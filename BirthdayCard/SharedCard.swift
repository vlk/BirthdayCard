//
//  SharedCard.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/31/26.
//

import SwiftUI
import UniformTypeIdentifiers

// Picture of the card, rendered only when it's needed for sharing
struct SharedCard: Transferable {
  let render: @MainActor @Sendable () -> UIImage?
  
  static var transferRepresentation: some TransferRepresentation {
    DataRepresentation(exportedContentType: .png) { card in
      guard let data = await card.render()?.pngData() else {
        throw CocoaError(.fileWriteUnknown)
      }
      return data
    }
    .suggestedFileName("Birthday card")
  }
}
