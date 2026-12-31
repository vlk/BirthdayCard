import SwiftUI

struct WelcomeView: View {
  @State var viewModel: WelcomeViewModel 
  @State private var showsPhotoPicker = false 
  // Card is shown while the theme is set
  @State private var cardTheme: BirthdayViewTheme?
  
  var body: some View {
    VStack(spacing: 32) {
      Text("Happy Birthday!")
        .font(.largeTitle)
      
      TextField("Enter name", text: $viewModel.name)
        .textFieldStyle(.roundedBorder)
      
      DatePicker(
        "Enter birthday", 
        selection: $viewModel.birthdayDate, 
        in: ...Date.now, 
        displayedComponents: [.date]
      )
      .datePickerStyle(.compact)
      
      ImagePickerView(theme: .green, image: viewModel.image) { 
        showsPhotoPicker = true
      }
      .photoSourcePicker(isPresented: $showsPhotoPicker, image: $viewModel.image)
      .aspectRatio(1.0, contentMode: .fit)
      .padding(.horizontal, 50)
      
      Button("Show birthday screen") {
        // Picked here, because destination closure is not called on every push
        cardTheme = .randomTheme()
      }
      .disabled(!viewModel.canOpenCard())
      
      Spacer()
    }
    .padding()
    .background {
      LinearGradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)], startPoint: .topTrailing, endPoint: .bottomTrailing)
        .ignoresSafeArea()
    }
    .navigationDestination(item: $cardTheme) { theme in
      BirthdayCardView(viewModel: viewModel.makeBirthdayCardViewModel(theme: theme))
    }
  }
}

#Preview {
  NavigationStack {
    WelcomeView(viewModel: WelcomeViewModel(service: StoredBirthdayCardService()))
  }
}
