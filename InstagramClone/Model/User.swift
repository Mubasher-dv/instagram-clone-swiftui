import Foundation
import FirebaseAuth

struct User: Identifiable, Codable, Hashable {
    let id: String;
    var username: String;
    var profileImageUrl: String?
    var fullName: String?
    var bio: String?
    let email: String
    
    var isCurrentUser: Bool {
        guard let currentUid =  Auth.auth().currentUser?.uid else { return false };
        return currentUid == id
    }
}

extension User {
    static var MOCK_USER: [User] = [
        .init(id: NSUUID().uuidString, username: "blackPanther", profileImageUrl:nil, fullName: "Black Panther", bio: "Black panther wakanda forever", email: "panther@yopmail.com"),
        .init(id: NSUUID().uuidString, username: "venom", profileImageUrl: nil, fullName: "Venom", bio: "Venom", email: "venom@yopmail.com"),
        .init(id: NSUUID().uuidString, username: "ironMan", profileImageUrl: nil, fullName: "Iron Man", bio: "Iron Man Bio", email: "ironman@yopmail.com"),
        .init(id: NSUUID().uuidString, username: "ironMan1", profileImageUrl: nil, fullName: "Iron Man1", bio: "Iron Man1 Bio", email: "ironman1@yopmail.com"),
        
    ]
}
