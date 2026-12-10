//
//  UserListViewModel.swift
//  SwiftConcurrency
//
//  Created by APPLE on 09/12/26.
//

import Foundation
@MainActor
class UserListViewModel: ObservableObject {
    @Published var users: [UserDetails] = []
    private var service: ServiceLayer
    init(service: ServiceLayer) {
        self.service = service
    }
    private var skip = 0
    private let limit = 30
    private var isLoader = false
    private var hasMoreData = true

   
    func userData() async {
        guard !isLoader && hasMoreData else {return}
        isLoader = true
        defer {
            isLoader = false
        }
        
        do {
            guard let response = try await service.featchUerData(limit, skip) else {
                            hasMoreData = false
                            return
                        }
            users.append(contentsOf: response.users)
            skip += response.users.count
            hasMoreData = response.users.count < response.total
        } catch {
            print(error.localizedDescription)
        }
    }

}
