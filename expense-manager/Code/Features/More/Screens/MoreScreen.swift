//
//  MoreScreen.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct MoreScreen: View {
    @EnvironmentObject var auth: Auth
    @State private var showBudgetScreen = false  // ← ADD THIS
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    NavigationLink(destination: BudgetScreen()) {  // ← UPDATE THIS
                        HStack {
                            Image(systemName: "wallet.pass")
                                .foregroundColor(.blue)
                            Text("Budget")
                        }
                    }
                }
                
                Section {
                    NavigationLink(destination: Text("Profile")) {
                        HStack {
                            Image(systemName: "person.circle")
                                .foregroundColor(.blue)
                            Text("Profile")
                        }
                    }
                }
                
                Section {
                    NavigationLink(destination: Text("Settings")) {
                        HStack {
                            Image(systemName: "gear")
                                .foregroundColor(.gray)
                            Text("Settings")
                        }
                    }
                }
                
                Section {
                    Button(action: {
                        auth.logout()
                    }) {
                        HStack {
                            Image(systemName: "arrow.right.square")
                                .foregroundColor(.red)
                            Text("Logout")
                                .foregroundColor(.red)
                        }
                    }
                }
            }
            .navigationTitle("More")
        }
    }
}

#Preview {
    MoreScreen()
        .environmentObject(Auth.shared)
}
