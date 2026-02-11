//
//  DecodeUsersService.swift
//  FriendsInfo
//
//  Created by Adam Herman on 09/02/2026.
//

import Foundation


struct DecodeUsersService {
    
    func decodeUsers() async throws -> [User] {
        guard let url = URL(string: "https://www.hackingwithswift.com/samples/friendface.json") else { return [] }
        let (data, _) = try await URLSession.shared.data(from: url)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        struct DecodableUser: Codable {
            let id: UUID
            let isActive: Bool
            let name: String
            let age: Int
            let company: String
            let email: String
            let address: String
            let about: String
            let registered: Date
            let tags: [String]
            let friends: [Person]
        }
        
        let decoded = try decoder.decode([DecodableUser].self, from: data)
        
        let users: [User] = decoded.map {
            User(
                id: $0.id,
                isActive: $0.isActive,
                name: $0.name,
                age: $0.age,
                company: $0.company,
                email: $0.email,
                address: $0.address,
                about: $0.about,
                registered: $0.registered,
                tags: $0.tags,
                friends: $0.friends
            )
        }
        
        return users
    }
}
