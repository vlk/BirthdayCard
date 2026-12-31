//
//  ImagePickerView.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI

struct ImagePickerView: View {
  let theme: BirthdayViewTheme
  let image: UIImage?
  // Camera button is shown only when there is an action for it
  let action: (() -> Void)?
  
  private let ringWidth: CGFloat = 7
  
  var body: some View {
    Color.clear
      .aspectRatio(1, contentMode: .fit)
      .overlay {
        backgroundImage
          .resizable()
          .scaledToFill()
          .allowsHitTesting(false) 
      }
      .clipShape(Circle())
      // Image ends under the middle of the ring, so it doesn't show outside of it
      .padding(ringWidth / 2)
      .overlay {
        Circle().strokeBorder(theme.ringColor, lineWidth: ringWidth)
      }
      .overlay {
        if let action {
          GeometryReader { geo in
            let radius = geo.size.width / 2
            // Middle of the ring at 45 degrees
            let offset = (radius - ringWidth / 2) * cos(.pi / 4)
            
            Button { 
              action()
            } label: { 
              theme.cameraIcon
            }
            .position(
              x: radius + offset,
              y: radius - offset
            )
          }
        }
      }
  }
  
  var backgroundImage: Image {
    if let image {
      Image(uiImage: image)
    } else {
      theme.placeholder
    }
  }
}

#Preview {
  ImagePickerView(theme: .green, image: nil, action: {})
}
