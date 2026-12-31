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
  var action: () -> Void
  
  var body: some View {
    Button {
      action()
    } label: {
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
  ShareButton(action: {})
}
