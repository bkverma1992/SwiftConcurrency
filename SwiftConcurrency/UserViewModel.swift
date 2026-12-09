//
//  UserViewModel.swift
//  SwiftConcurrency
//
//  Created by APPLE on 08/12/26.
//

import Foundation
import SwiftUI

class UserViewModel: ObservableObject {
    @Published var userName: String = ""
    
    
    func fetchUser() async -> String {
        try? await Task.sleep(nanoseconds: 5)
        return "Bhoopendra"
    }
    
    func fetchUserAge() async -> Int {
        try? await Task.sleep(nanoseconds: 5)
        return 28
    }
    
    func getUser() {
        Task {
            let name = await fetchUser()
            print(name)
            userName = name
        }
    }
    
    func getUserUsingAsynclet() async -> String {
        async let user = fetchUser()
        async let userAge = fetchUserAge()
        let userData = await user
        let userage = await userAge
        let data = "\(userData)\(userage)"
        return data
    }
    
    func fetchProfile() async throws -> [String] {
        
        return ["Bhoopendra", "Rahul", "Amit"]
    }
    
    func fetchPosts() async throws -> [String] {
        
        return ["Post 1", "Post 2", "Post 3"]
    }
    
    func getUserData() async {
        
        do {
            async let userPorofile = fetchProfile()
            async let userPost = fetchPosts()
            let profile = try await userPorofile
            let post = try await userPost
            
            let (prfl, pst) = try await (userPorofile, userPost)
            print(prfl)
            print(pst)
        } catch {
            print(error.localizedDescription)
        }
    }
}
