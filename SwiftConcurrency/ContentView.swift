//
//  ContentView.swift
//  SwiftConcurrency
//
//  Created by APPLE on 08/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = UserViewModel()

    
    var body: some View {
        VStack {
            Text(vm.userName)
        }
        .task {
            vm.getUser()
            print(vm.userName)
            print(await vm.getUserUsingAsynclet())
        }
        
        .padding()
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
