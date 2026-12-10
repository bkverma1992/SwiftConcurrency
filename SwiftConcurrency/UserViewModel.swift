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
    
    // Find mistakes
    func fetchUserM() async -> String {
        
        return "Bhoopendra"
    }
    
    func getUserM() {
        Task.detached { [self] in
            let name = await fetchUserM()
            await MainActor.run {
                self.userName = name
                print(self.userName)
            }
        }
    }
    
    func cancelTaskM() {
        
        Task.isCancelled
    }
    /*
     Next advanced question – Scenario
     Maan lijiye aapke paas 3 APIs hain:
     1. fetchProfile() – Profile data
     2. fetchPosts() – Posts data
     3. fetchComments() – Comments data
     Lekin ab requirement hai ki API 2 ka result API 1 ke result par depend karta hai, aur API 3 independent hai.
     */
    
    func fetchComments() async throws -> [String] {
        return ["This is first comment", "Hello", "Hi User", "Yes Please"]
    }
    
    func fetchPosts(profile: String) async throws -> [String] {
        return ["Post 1", "Post 2"]
    }
    func profile() async throws -> String {
        return "Bhoopendra"
    }
    
    func fetch3Api() {
        Task {
            do {
                async let profile = profile()
                async let comments = fetchComments()
                
                // Wait for profile
                let profileData = try await profile
                
                // Posts depend on profile
                let postData = try await fetchPosts(
                    profile: profileData
                )
                
                // Wait for comments
                let commentsData = try await comments
                
                print("Profile:", profileData)
                print("Posts:", postData)
                print("Comments:", commentsData)
                
            } catch {
                print("Error:", error.localizedDescription)
            }
        }
    }
    
}
