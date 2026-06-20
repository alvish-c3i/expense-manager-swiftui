//
//  HomeScreen.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct HomeScreen: View {
    @StateObject private var viewModel = HomeViewModel()
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Summary Card
                    SummaryCard(
                        totalExpenses: viewModel.totalExpensesThisMonth,
                        monthlyBudget: viewModel.monthlyBudget,
                        remainingBudget: viewModel.remainingBudget,
                        budgetPercentage: viewModel.budgetPercentage
                    )
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Category Breakdown
                    CategoryBreakdown(
                        expensesByCategory: viewModel.expensesByCategory,
                        totalExpenses: viewModel.totalExpensesThisMonth
                    )
                    .padding(.horizontal)
                    
                    // Recent Transactions
                    RecentTransactions(expenses: viewModel.recentExpenses) { expense in
                        // Handle transaction tap - will navigate to detail later
                        print("Tapped: \(expense.category.rawValue)")
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                }
            }
            .navigationTitle("Expense Manager")
            .navigationBarTitleDisplayMode(.large)
            .refreshable {
                await viewModel.loadExpenses()
            }
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                }
            }
        }
    }
}

#Preview {
    HomeScreen()
}
