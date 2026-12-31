//
//  PhotoSourcePicker.swift
//  BirthdayCard
//
//  Created by Vladimir Kolbun on 12/30/26.
//

import SwiftUI
import PhotosUI
import os

// Lets user choose to get photo from the camera or the photo library
private struct PhotoSourcePicker: ViewModifier {
  @Binding var isPresented: Bool
  @Binding var image: UIImage?
  
  @State private var showsCamera = false
  @State private var showsLibrary = false
  @State private var libraryItem: PhotosPickerItem?
  
  func body(content: Content) -> some View {
    content
      .confirmationDialog("Add photo", isPresented: $isPresented) {
        if UIImagePickerController.isSourceTypeAvailable(.camera) {
          Button("Take Photo") { showsCamera = true }
        }
        Button("Choose from Library") { showsLibrary = true }
      }
      .fullScreenCover(isPresented: $showsCamera) {
        CameraView(selectedImage: $image)
          .ignoresSafeArea()
      }
      .photosPicker(isPresented: $showsLibrary, selection: $libraryItem, matching: .images)
      .onChange(of: libraryItem) { _, item in
        guard let item else { return }
        // Reset selection, so the same photo can be picked again
        libraryItem = nil
        Task { await load(item) }
      }
  }
  
  private func load(_ item: PhotosPickerItem) async {
    do {
      if let data = try await item.loadTransferable(type: Data.self),
         let photo = UIImage(data: data) {
        image = photo
      } else {
        Logger().error("Selected photo has an unsupported format")
      }
    } catch {
      Logger().error("Failed to load selected photo: \(error)")
    }
  }
}

extension View {
  func photoSourcePicker(isPresented: Binding<Bool>, image: Binding<UIImage?>) -> some View {
    modifier(PhotoSourcePicker(isPresented: isPresented, image: image))
  }
}
