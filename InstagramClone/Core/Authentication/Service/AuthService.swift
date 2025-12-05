import Foundation
import FirebaseAuth
import FirebaseFirestore

class AuthService {
    
    @Published var userSession: FirebaseAuth.User?;
    @Published var currentUser: User?
    
    static let shared = AuthService()
    
    init() {
        
        Task {
            try await loadUserData()
        }
        
    }
    
    @MainActor
    func loginWithEmail(email:String, password: String)async throws {
        do {
            let result = try await Auth.auth().signIn(withEmail: email, password: password);
            self.userSession = result.user;
            try await loadUserData()
        } catch {
            print("DEBUG: error in loginWithEmail \(error.localizedDescription)")
        }
    }
    
    @MainActor
    func createUser(email:String, password: String, username: String) async throws {
        do {
            let result = try await Auth.auth().createUser(withEmail: email, password: password);
            
            self.userSession = result.user;
            
            try await uploadUserData(uid: result.user.uid, username: username, email: email)
        } catch {
            print("DEBUG: error in createUser \(error.localizedDescription)")
        }
    }
    
    @MainActor
    func loadUserData() async throws {
        self.userSession = Auth.auth().currentUser;
        guard let currentUid = userSession?.uid else { return }
        self.currentUser = try await UserService.fetchUser(uid: currentUid)
    }
    
    func signOut(){
        do {
             try Auth.auth().signOut()
             self.userSession = nil;
            self.currentUser = nil;
        } catch  {
            print("DEBUG: error in signOut \(error.localizedDescription)")
        }
    }
    
    private func uploadUserData(uid: String, username: String, email: String) async throws {
        let user = User(id: uid, username: username, email: email);
        self.currentUser = user;
        guard let encodedUser = try? Firestore.Encoder().encode(user) else { return }
        
        try await Firestore.firestore().collection("users").document(user.id).setData(encodedUser)
    }
}
