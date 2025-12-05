import Foundation

class LoginViewModel: ObservableObject{
    @Published var email: String = "";
    @Published var password: String = "";
    
    func login() async throws {
        try? await AuthService.shared.loginWithEmail(email: email, password: password)
    }
}
