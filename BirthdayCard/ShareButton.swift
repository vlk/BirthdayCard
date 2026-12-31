//
//  ShareButton.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI

struct TrailingIconLabelStyle: LabelStyle {
  func makeBody(configuration: Configuration) -> some View {
    HStack {
      configuration.title
      configuration.icon
    }
  }
}

struct ShareButton: View {
  let card: SharedCard
  let thumbnail: Image
  
  var body: some View {
    ShareLink(
      item: card,
      preview: SharePreview("Birthday card", image: thumbnail)
    ) {
      Label("Share the news", image: .icShare)
        .labelStyle(TrailingIconLabelStyle())
        .font(.system(size: 16))
        .foregroundStyle(.white)
        .padding(.vertical, 10)
        .padding(.horizontal)
        .background(
          Color.shareButtonBackground, in: .capsule
        )
    }
  }
}

#Preview {
  ShareButton(card: SharedCard { nil }, thumbnail: BirthdayViewTheme.green.placeholder)
}
