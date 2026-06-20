//
//  BudgetViewModel.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import Foundation
import SwiftUI

class BudgetViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var monthlyBudget: String = "50000"
    @Published var categoryBudgets: [ExpenseCategory: String] = [:]
    @Published var expenses: [Expense] = []
    @Published var isLoading: Bool = false
    @Published var error: String? = nil
    
    // MARK: - Computed Properties
    var monthlyBudgetDouble: Double {
        Double(monthlyBudget.replacingOccurrences(of: ",", with: "")) ?? 0
    }
    
    var totalExpensesThisMonth: Double {
        let calendar = Calendar.current
        let now = Date()
        
        return expenses.filter { expense in
            calendar.isDate(expense.date, equalTo: now, toGranularity: .month)
        }.reduce(0) { $0 + $1.amount }
    }
    
    var remainingBudget: Double {
        monthlyBudgetDouble - totalExpensesThisMonth
    }
    
    var budgetPercentage: Double {
        guard monthlyBudgetDouble > 0 else { return 0 }
        return min((totalExpensesThisMonth / monthlyBudgetDouble) * 100, 100)
    }
    
    var expensesByCategory: [ExpenseCategory: Double] {
        let calendar = Calendar.current
        let now = Date()
        
        return Dictionary(grouping: expenses.filter { expense in
            calendar.isDate(expense.date, equalTo: now, toGranularity: .month)
        }, by: { $0.category })
        .mapValues { expenses in
            expenses.reduce(0) { $0 + $1.amount }
        }
    }
    
    var categoryBudgetStatus: [(category: ExpenseCategory, budget: Double, spent: Double, remaining: Double, percentage: Double)] {
        expensesByCategory.map { (category, spent) in
            let budget = categoryBudgets[category].flatMap { Double($0.replacingOccurrences(of: ",", with: "")) } ?? 0
            let remaining = budget - spent
            let percentage = budget > 0 ? (spent / budget) * 100 : 0
            
            return (
                category: category,
                budget: budget,
                spent: spent,
                remaining: remaining,
                percentage: min(percentage, 100)
            )
        }.sorted { $0.spent > $1.spent }
    }
    
    // MARK: - Initialization
    init() {
        loadMockData()
    }
    
    // MARK: - Mock Data
    private func loadMockData() {
        let calendar = Calendar.current
        let now = Date()
        
        expenses = [
            Expense(category: .food, amount: 2500, date: now),
            Expense(category: .rent, amount: 15000, date: now),
            Expense(category: .gym, amount: 1500, date: calendar.date(byAdding: .day, value: -2, to: now)!),
        ]
        
        // Initialize category budgets
        for category in ExpenseCategory.allCases {
            categoryBudgets[category] = ""
        }
    }
    
    // MARK: - Actions
    func updateCategoryBudget(_ category: ExpenseCategory, amount: String) {
        categoryBudgets[category] = amount
    }
    
    func getCategoryBudget(_ category: ExpenseCategory) -> String {
        categoryBudgets[category] ?? ""
    }
    
    func saveBudget() async {
        guard monthlyBudgetDouble > 0 else {
            error = "Please enter a valid monthly budget"
            return
        }
        
        isLoading = true
        error = nil
        
        // Create budget object
        let budgetAmounts = categoryBudgets.compactMapValues { amount in
            Double(amount.replacingOccurrences(of: ",", with: ""))
        }
        
        let budget = Budget(
            monthlyBudget: monthlyBudgetDouble,
            categoryBudgets: budgetAmounts,
            updatedAt: Date()
        )
        
        // TODO: Replace with actual API call
        // Example:
        // do {
        //     try await SaveBudgetAction(budget: budget).call()
        //     await MainActor.run {
        //         // Success - maybe show success message
        //     }
        // } catch {
        //     await MainActor.run {
        //         self.error = error.localizedDescription
        //     }
        // }
        
        // For now, simulate API delay
        try? await Task.sleep(nanoseconds: 500_000_000)
        
        await MainActor.run {
            self.isLoading = false
            print("Budget saved: ₹\(budget.monthlyBudget)")
        }
    }
}
