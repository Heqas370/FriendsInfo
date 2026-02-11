//
//  ContentView.swift
//  FriendsInfo
//
//  Created by Adam Herman on 09/02/2026.
//

import Foundation
import SwiftUI
import SwiftData

struct ContentView: View {
    
    @Environment(\.modelContext) var modelContext
    @State private var users: [User] = []
    @State private var searchText: String = ""
    @State private var statusFilter: StatusFilter = .all
    let userService = DecodeUsersService()
    @State private var sortOrder = [
        SortDescriptor(\User.name),
        SortDescriptor(\User.age)
    ]
    
    enum StatusFilter: String, CaseIterable, Identifiable {
        case all = "All"
        case active = "Active"
        case inactive = "Inactive"
        var id: String { rawValue }
    }
    
    var body: some View {
        NavigationStack {
            Picker("Status", selection: $statusFilter) {
                ForEach(StatusFilter.allCases) { filter in
                    Text(filter.rawValue).tag(filter)
                }
            }
            .pickerStyle(.segmented)
            .padding(.horizontal, 20)
            .padding(.top, 8)
            
            ScrollView{
                ForEach(filteredAndSortedUsers) { user in
                    NavigationLink(destination: UserDetailView(user: user)){
                        HStack {
                            Text(user.name).font(.title3)
                            Spacer()
                            VStack(alignment: .center, spacing: 5){
                                Text(String(user.age))
                                    .font(.headline)
                                Text(user.isActive ? "Active" : "Inactive")
                                    .foregroundStyle(user.isActive ? .green : .red)
                            }
                        }
                    }
                }
            }
            .searchable(text: $searchText, placement: .automatic, prompt: "Search by name, company, or email")
            .toolbar{
                Menu("Sort", systemImage: "arrow.up.arrow.down", ){
                    Picker("Sort", selection: $sortOrder){
                        Text("Sort alphabetically").tag([
                                SortDescriptor(\User.name),
                                SortDescriptor(\User.age)
                        ])
                        Text("Sort by age").tag([
                                SortDescriptor(\User.age),
                                SortDescriptor(\User.name)
                        ])
                    }
                }
            }
            .padding(.horizontal, 20)
            .foregroundStyle(.black)
            .navigationTitle("Friends Info")
            .navigationBarTitleDisplayMode(.inline)
            .task {
                await loadAndSave()
            }
        }
    }
    
    private var filteredAndSortedUsers: [User] {
        let trimmed = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        let filteredBySearch: [User]
        if trimmed.isEmpty {
            filteredBySearch = users
        } else {
            filteredBySearch = users.filter { user in
                let haystack = [user.name, user.company, user.email].joined(separator: " ").lowercased()
                return haystack.contains(trimmed.lowercased())
            }
        }

        let filteredByStatus: [User]
        switch statusFilter {
        case .all:
            filteredByStatus = filteredBySearch
        case .active:
            filteredByStatus = filteredBySearch.filter { $0.isActive }
        case .inactive:
            filteredByStatus = filteredBySearch.filter { !$0.isActive }
        }

        return filteredByStatus.sorted(using: sortOrder)
    }
    
    func loadAndSave() async {
        
        do {
            let users = try await userService.decodeUsers()
            
            for user in users {
                modelContext.insert(user)
            }
            try modelContext.save()
            self.users = users
        }
        catch{
            print("Error: \(error.localizedDescription)")
        }
    }
}

#Preview {
    ContentView()
}
