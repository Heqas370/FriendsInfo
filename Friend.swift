//
//  Friend.swift
//  FriendsInfo
//
//  Created by Adam Herman on 09/02/2026.
//

import Foundation
import SwiftData
import Observation

struct Person: Codable {
    var id: UUID
    var name: String
}

@Model
class User {
    var id: UUID
    var isActive: Bool
    var name: String
    var age: Int
    var company: String
    var email: String
    var address: String
    var about: String
    var registered: Date
    var tags: [String]
    var friends: [Person]
    
    init(id: UUID, isActive: Bool, name: String, age: Int, company: String, email: String, address: String, about: String, registered: Date, tags: [String], friends: [Person]) {
        self.id = id
        self.isActive = isActive
        self.name = name
        self.age = age
        self.company = company
        self.email = email
        self.address = address
        self.about = about
        self.registered = registered
        self.tags = tags
        self.friends = friends
    }
}

struct UserField {
    let label: String
    let value: String
}

extension User {
    var children: [UserField] {
        [
            UserField(label: "company", value: company),
            UserField(label: "email", value: email),
            UserField(label: "address", value: address),
            UserField(label: "about", value: about),
            UserField(label: "registered", value: DateFormatter.localizedString(from: registered, dateStyle: .medium, timeStyle: .short)),
        ]
    }
}
