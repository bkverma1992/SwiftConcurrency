//
//  UserListModel.swift
//  SwiftConcurrency
//
//  Created by APPLE on 09/12/26.
//

import Foundation
struct UserListModel: Codable {
    var users: [UserDetails]
    var limit: Int
    var skip: Int
    var total: Int
}

struct UserDetails: Codable, Identifiable {
    var id: Int
    var firstName: String
    var lastName: String
    var email: String
    var image: String
    var phone: String
    var userAgent: String
}
