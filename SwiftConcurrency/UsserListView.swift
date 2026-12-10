//
//  UsserListView.swift
//  SwiftConcurrency
//
//  Created by APPLE on 09/12/26.
//

import SwiftUI

struct UsserListView: View {
    @StateObject var vm: UserListViewModel
    init() {
        _vm = StateObject(wrappedValue: UserListViewModel(service: ServiceLayer()))
    }
    
    var body: some View {
        List(vm.users) { data in
            VStack(alignment: .leading, spacing: 4) {
                Text(data.firstName)
                Text(data.lastName)
                Text(data.userAgent)
            }
            .onAppear{
                print("Hello")
            }
        }
        .padding(.leading, 16)
        
        .task {
            if vm.users.isEmpty {
                await vm.userData()
            }
        }
        .task(id: vm.users.last?.id){
            if !vm.users.isEmpty {
                await vm.userData()
            }
        }
    }
}

struct UsserListView_Previews: PreviewProvider {
    static var previews: some View {
        UsserListView()
    }
}
