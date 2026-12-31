import SwiftUI

@main struct MyApp: App {
  @State private var cardService = StoredBirthdayCardService() 
  var body: some Scene {
    WindowGroup {
      NavigationStack {
        WelcomeView(
          viewModel: WelcomeViewModel(service: cardService)
        )
      }
    }
  }
}
