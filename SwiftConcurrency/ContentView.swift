//
//  ContentView.swift
//  SwiftConcurrency
//
//  Created by APPLE on 08/12/26.
//

import SwiftUI

struct ContentView: View {
    @StateObject private var vm = UserViewModel()
    @State private var navigatation = false
    
    
    var body: some View {
        NavigationStack {
            VStack {
                Text(vm.userName)
                Button("Next Screen") {
                    print("Click Action")
                    navigatation = true
                }
            }
            .task {
                vm.getUser()
                print(vm.userName)
                print(await vm.getUserUsingAsynclet())
            }
            
            .padding()
            .navigationDestination(isPresented: $navigatation) {
                UsserListView()
            }
        }
        
        
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}
