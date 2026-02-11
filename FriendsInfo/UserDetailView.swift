//
//  UserDetailView.swift
//  FriendsInfo
//
//  Created by Adam Herman on 09/02/2026.
//

import Foundation
import SwiftUI
import SwiftData

struct UserDetailView: View {
    
    let user: User
    
    var body: some View {
        NavigationStack {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 5) {
                    ForEach(user.children, id: \.label) { child in
                        FieldRow(field: child.label, userDetail: child.value)
                    }
                }
            }
            .background(
                LinearGradient(colors: [Color.white, Color.blue],
                               startPoint: .topLeading,
                               endPoint: .bottomLeading)
                    .ignoresSafeArea()
            )
            .navigationTitle(user.name)
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct FieldRow: View {
    
    let field: String
    let userDetail: String
    
    var body: some View {
        VStack(spacing: 2) {
            VStack(alignment: .leading, spacing: 8) {
                Text(field)
                    .font(.headline)
                    .foregroundStyle(.secondary)
                Text(userDetail)
                    .foregroundStyle(.primary)
            }
            .padding(12)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color(.systemBackground))
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(Color.black, lineWidth: 1)
            )
            .clipShape(RoundedRectangle(cornerRadius: 10))
        }
        .padding(.horizontal, 8)
        .frame(maxWidth: .infinity)
    }
}


#Preview{
    
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: User.self, configurations: config)
        let example = User(id: UUID(), isActive: false, name: "Martyna", age: 27, company: "unemployed", email: "martyna@example.com", address: "London", about: "I like cats", registered: .now, tags: ["happy", "cat lover"], friends: [Person(id: UUID(), name: "Tom Hanks"), Person(id: UUID(), name: "Lady Gaga")])
        
        return UserDetailView(user: example)
            .modelContainer(container)
    }
    catch{
       return Text("Error: \(error.localizedDescription)")
        
    }
}
