//
//  ImagePickerView.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI

struct ImagePickerView: View {
  let theme: Theme
  let image: UIImage?
  let action: () -> Void
  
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
      .overlay {
        GeometryReader { geo in
          let radius = geo.size.width / 2
          let offset = radius * cos(.pi / 4)
          
          Button { 
            action()
          } label: { 
            theme.cameraIcon
          }
          // Approximately 0.5 + radius*sqrt(2)/2 to place button at 45 degrees
          .position(
            x: radius + offset,
            y: radius - offset
          )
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

extension ImagePickerView {
  enum Theme: String {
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
    
    var placeholder: Image { Image("Default_place_holder_\(rawValue)") }
    
  }
}

#Preview {
  ImagePickerView(theme: .green, image: nil, action: {})
}
