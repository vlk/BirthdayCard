import SwiftUI
import Playgrounds

struct WelcomeView: View {
  @State var viewModel: WelcomeViewModel 
  @State private var showsImagePicker = false 
  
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
        showsImagePicker = true
      }
      .aspectRatio(1.0, contentMode: .fit)
      .padding(.horizontal, 50)
      
      Button("Show birthday screen") {
        
      }
      .disabled(!viewModel.canOpenCard())
      
      Spacer()
    }
    .padding()
    .background {
      LinearGradient(colors: [Color.green.opacity(0.3), Color.blue.opacity(0.3)], startPoint: .topTrailing, endPoint: .bottomTrailing)
        .ignoresSafeArea()
    }
    .fullScreenCover(isPresented: $showsImagePicker) {
      CameraView(selectedImage: $viewModel.image)
        .ignoresSafeArea()
    }
  }
}

#Preview {
  WelcomeView(viewModel: WelcomeViewModel(service: BirthdayCardService()))
}
