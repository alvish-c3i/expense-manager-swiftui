//
//  MainTabView.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

//
//  MainTabView.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct MainTabView: View {
    @State private var selectedTab = 0
    var body: some View {
        TabView(selection: $selectedTab) {
            // Tabs will go here
            // Home Tab
            HomeScreen()
                .tabItem {
                    Image(systemName: selectedTab == 0 ? "house.fill" : "house")
                    Text("Home")
                }
                .tag(0)
            // Add Expense Tab (placeholder for now)
            AddExpenseScreen()
                .font(.title)
                .foregroundColor(.secondary)
                .tabItem {
                    Image(systemName: selectedTab == 1 ? "plus.circle.fill" : "plus.circle")
                    Text("Add")
                }
                .tag(1)
            // Statistics Tab (placeholder for now)
            TransactionsScreen()
                .tabItem {
                    Image(systemName: selectedTab == 2 ? "list.bullet" : "list.bullet")
                    Text("Transactions")
                }
                .tag(2)
            // More Tab (placeholder for now)
            MoreScreen()
            .tabItem {
                Image(systemName: selectedTab == 3 ? "ellipsis.circle.fill" : "ellipsis.circle")
                Text("More")
            }
            .tag(3)
        }
        .accentColor(.blue)
    }
}

#Preview {
    MainTabView()
}
