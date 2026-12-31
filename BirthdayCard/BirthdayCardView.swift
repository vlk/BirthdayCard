//
//  BirthdayCardView.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI

struct BirthdayCardView: View {
  @State var viewModel: BirthdayCardViewModel
  @State private var showsPhotoPicker = false
  @State private var cardSize = CGSize.zero
  @State private var safeAreaInsets = EdgeInsets()
  
  @Environment(\.dismiss) private var dismiss
  @Environment(\.displayScale) var displayScale
  
  var body: some View {
    cardView(showsControls: true)
      .onGeometryChange(for: CGSize.self) { $0.size } action: { cardSize = $0 }
      .onGeometryChange(for: EdgeInsets.self) { $0.safeAreaInsets } action: { safeAreaInsets = $0 }
      .overlay(alignment: .topLeading) { backButton }
      .photoSourcePicker(isPresented: $showsPhotoPicker, image: $viewModel.image)
      // Hide standard navigation bar for proper layout
      .toolbar(.hidden, for: .navigationBar)
  }
  
  // Used both on the screen and for the shared image, which has no controls
  private func cardView(showsControls: Bool) -> some View {
    VStack(spacing: 0) {
      topView
      photoPlaceholder
      bottomView(showsControls: showsControls)
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    // Each next background is placed below the previous one
    .background { backgroundImage }
    .backgroundPreferenceValue(PhotoBoundsKey.self) { bounds in
      GeometryReader { geo in
        if let bounds {
          let rect = geo[bounds]
          photoPicker(showsControls: showsControls)
            .frame(width: rect.width, height: rect.height)
            .position(x: rect.midX, y: rect.midY)
        }
      }
    }
    .background(viewModel.theme.backgroundColor)
  }
  
  private var backButton: some View {
    Button {
      dismiss()
    } label: {
      Image(.icBack)
        .frame(width: 44, height: 44)
        .contentShape(.rect)
    }
    .padding(.leading, 12)
  }
  
  private var topView: some View {
    VStack(spacing: 0) {
      Spacer(minLength: 20)
      Text(viewModel.nameText)
        .font(.system(size: 21))
        .foregroundStyle(.birthdayText)
        .lineLimit(2)
        .minimumScaleFactor(0.5)
        .multilineTextAlignment(.center)
        // Take height for two lines from the photo, instead of truncating the name
        .fixedSize(horizontal: false, vertical: true)
        // Keep the name clear of the back button
        .padding(.horizontal, 56)
        .padding(.bottom, 13)

      HStack(spacing: 22) {
        Image(.leftSwirls)
        Image(viewModel.ageImageKey)
        Image(.rightSwirls)
      }

      Text(viewModel.ageText)
        .font(.system(size: 21))
        .foregroundStyle(.birthdayText)
        .lineLimit(1)
        .padding(.top, 14)
      Spacer(minLength: 15)
    }
  }
  
  // Placeholder view to reserve space for the photo and calculate its layout
  private var photoPlaceholder: some View {
    Color.clear
      .aspectRatio(1, contentMode: .fit)
      .anchorPreference(key: PhotoBoundsKey.self, value: .bounds) { $0 }
      .padding(.horizontal, 50)
      .padding(.bottom, 15)
      .layoutPriority(1)
      .allowsHitTesting(false)
  }
  
  private func photoPicker(showsControls: Bool) -> some View {
    ImagePickerView(
      theme: viewModel.theme,
      image: viewModel.image,
      action: showsControls ? { showsPhotoPicker = true } : nil
    )
  }
  
  private var backgroundImage: some View {
    Color.clear
      // Fit the width and pin to the bottom, theme's color fills the rest
      .overlay(alignment: .bottom) {
        viewModel.theme.backgroundImage
          .resizable()
          .scaledToFit()
          .fixedSize(horizontal: false, vertical: true)
      }
      .ignoresSafeArea()
      .allowsHitTesting(false)
  }
  
  private func bottomView(showsControls: Bool) -> some View {
    VStack(spacing: 0) {
      Image(.nanitLogo)
      
      ShareButton(card: SharedCard { renderCard() }, thumbnail: thumbnail)
        .padding(.vertical, 53)
        // Invisible button keeps its space, so the layout is the same
        .opacity(showsControls ? 1 : 0)
    }
  }
  
  private var thumbnail: Image {
    viewModel.image.map { Image(uiImage: $0) } ?? viewModel.theme.placeholder
  }
  
  private func renderCard() -> UIImage? {
    // Same size as the screen, including the area under the system bars.
    // There is no status bar in the image, so the text is centered from its top edge
    var insets = safeAreaInsets
    insets.top = 0
    let card = cardView(showsControls: false)
      .safeAreaPadding(insets)
      .frame(
        width: cardSize.width + safeAreaInsets.leading + safeAreaInsets.trailing,
        height: cardSize.height + safeAreaInsets.top + safeAreaInsets.bottom
      )
    let renderer = ImageRenderer(content: card)
    renderer.scale = displayScale
    renderer.isOpaque = true
    return renderer.uiImage
  }
}

private struct PhotoBoundsKey: PreferenceKey {
  static let defaultValue: Anchor<CGRect>? = nil
  
  static func reduce(value: inout Anchor<CGRect>?, nextValue: () -> Anchor<CGRect>?) {
    value = value ?? nextValue()
  }
}

#Preview {
  NavigationStack {
    BirthdayCardView(viewModel: BirthdayCardViewModel(service: StoredBirthdayCardService(), theme: .randomTheme()))
  }
}
