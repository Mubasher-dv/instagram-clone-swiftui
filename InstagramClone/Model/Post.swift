

import Foundation
import Firebase

struct Post: Identifiable, Codable, Hashable {
    let id: String;
    let ownerUid: String;
    let caption: String;
    let likes: Int
    let imageUrl: String
    let timeStamp: Timestamp;
    var user: User?
}


extension Post {
    static var MOCK_POST: [Post] = [
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "This is the test caption for now", likes: 2, imageUrl: "blackPanther", timeStamp: Timestamp(), user: User.MOCK_USER[0]),
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "Wakanda Forever", likes: 2, imageUrl: "blackPanther1", timeStamp: Timestamp(), user: User.MOCK_USER[1]),
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "Tony Stark little caption", likes: 2, imageUrl: "ironMan", timeStamp: Timestamp(), user: User.MOCK_USER[2]),
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "Iron Man 1", likes: 2, imageUrl: "ironMan1", timeStamp: Timestamp(), user: User.MOCK_USER[0]),
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "This is the test caption for now", likes: 2, imageUrl: "blackPanther", timeStamp: Timestamp(), user: User.MOCK_USER[1]),
        .init(id: NSUUID().uuidString, ownerUid: NSUUID().uuidString, caption: "This is the test caption for now", likes: 2, imageUrl: "blackPanther1", timeStamp: Timestamp(), user: User.MOCK_USER[2]),
    ]
}
