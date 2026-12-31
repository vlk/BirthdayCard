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
  @Environment(\.dismiss) private var dismiss
  
  var body: some View {
    VStack(spacing: 0) {
      topView
      photoPlaceholder
      bottomView
    }
    .frame(maxWidth: .infinity, maxHeight: .infinity)
    // Each next background is placed below the previous one
    .background { backgroundImage }
    .backgroundPreferenceValue(PhotoBoundsKey.self) { bounds in
      GeometryReader { geo in
        if let bounds {
          let rect = geo[bounds]
          photoPicker
            .frame(width: rect.width, height: rect.height)
            .position(x: rect.midX, y: rect.midY)
        }
      }
    }
    .background(viewModel.theme.backgroundColor)
    .overlay(alignment: .topLeading) { backButton }
    // Hide standard navigation bar for proper layout
    .toolbar(.hidden, for: .navigationBar)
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
  
  private var photoPicker: some View {
    ImagePickerView(theme: viewModel.theme, image: viewModel.image) {
      showsPhotoPicker = true
    }
    .photoSourcePicker(isPresented: $showsPhotoPicker, image: $viewModel.image)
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
  
  private var bottomView: some View {
    VStack(spacing: 0) {
      Image(.nanitLogo)
      
      ShareButton(action: {})
        .padding(.vertical, 53)
    }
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
