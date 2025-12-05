import SwiftUI
import UserNotifications

struct ContentView: View {
    let notificationCenter = UNUserNotificationCenter.current()
    
    @StateObject var viewModel = ContentViewModel();
    @StateObject var registrationViewModel = RegistrationViewModel();
    
    var body: some View {
        Group {
            if viewModel.userSession == nil {
                LoginView()
                    .environmentObject(registrationViewModel)
            } else if let currentUser = viewModel.currentUser {
                MainTabView(user: currentUser)
            }
        }
        
        VStack {
            Button("Request Notification Access") {
                Task {
                    do {
                        try await notificationCenter.requestAuthorization(options: [.alert, .badge, .sound])
                    } catch {
                        print("Request authorization error")
                    }
                }
            }
            .buttonStyle(.borderedProminent)
        }
    }
}
//#Preview {
//    ContentView()
//}
