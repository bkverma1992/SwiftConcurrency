//
//  UserServiceLayer.swift
//  SwiftConcurrency
//
//  Created by APPLE on 10/12/26.
//
protocol UserServiceProtocol {
    func featchUerData(_ limit: Int,_ skip: Int) async throws -> UserListModel?
}

import Foundation
class ServiceLayer: UserServiceProtocol {
    func featchUerData(_ limit: Int,_ skip: Int) async throws -> UserListModel? {
        let url = "https://dummyjson.com/users?limit=\(limit)&&skip=\(skip)"
        let serviceURL = URL(string: url)
        guard let urlService = serviceURL else {
            return nil
        }
        let (data, response) = try await URLSession.shared.data(from: urlService)
        if let response = response as? HTTPURLResponse {
            if response.statusCode == 200 {
                print("Success")
            } else {
                throw URLError(.badServerResponse)
            }
        }
        
        let userData = try JSONDecoder().decode(UserListModel.self, from: data)
        return userData
    }
}
