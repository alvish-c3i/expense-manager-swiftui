//
//  HomeViewModel.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import Foundation
import SwiftUI

class HomeViewModel: ObservableObject {
    @Published var expenses: [Expense] = []
    @Published var monthlyBudget: Double = 50000.0
    @Published var selectedMonth: Date = Date()
    @Published var isLoading: Bool = false
    @Published var error: String? = nil
    
    var totalExpensesThisMonth: Double {
        expenses.filter { expense in
            Calendar.current.isDate(expense.date, equalTo: selectedMonth, toGranularity: .month)
        }.reduce(0) { $0 + $1.amount }
    }
    var remainingBudget: Double {
        monthlyBudget - totalExpensesThisMonth
    }
    var budgetPercentage: Double {
        guard monthlyBudget > 0 else { return 0 }
        return min((totalExpensesThisMonth / monthlyBudget) * 100, 100)
    }
    var expensesByCategory: [ExpenseCategory: Double] {
        Dictionary(grouping: expenses.filter { expense in
            Calendar.current.isDate(expense.date, equalTo: selectedMonth, toGranularity: .month)
        }, by: { $0.category })
        .mapValues { expenses in
            expenses.reduce(0) { $0 + $1.amount }
        }
    }
    var recentExpenses: [Expense] {
        Array(expenses.sorted { $0.date > $1.date }.prefix(5))
    }
    
    init() {
        loadMockData()
    }
    
    // MARK: - Mock Data (Will be replaced with API call)
    private func loadMockData() {
        let calendar = Calendar.current
        let now = Date()
        
        expenses = [
            // This month's expenses
            Expense(category: .food, amount: 2500, date: now, description: "Grocery shopping", paymentMethod: "UPI"),
            Expense(category: .gym, amount: 1500, date: calendar.date(byAdding: .day, value: -2, to: now)!, description: "Monthly membership", paymentMethod: "Card"),
            Expense(category: .fuel, amount: 1200, date: calendar.date(byAdding: .day, value: -5, to: now)!, paymentMethod: "Cash"),
            Expense(category: .bikeMaintenance, amount: 800, date: calendar.date(byAdding: .day, value: -7, to: now)!, description: "Oil change", paymentMethod: "UPI"),
            Expense(category: .rent, amount: 15000, date: calendar.date(byAdding: .day, value: -1, to: now)!, description: "Monthly rent", paymentMethod: "Bank Transfer"),
            Expense(category: .investmentSIP, amount: 5000, date: calendar.date(byAdding: .day, value: -3, to: now)!, paymentMethod: "Auto Debit"),
            Expense(category: .loanEMI, amount: 8000, date: calendar.date(byAdding: .day, value: -1, to: now)!, paymentMethod: "Auto Debit"),
            Expense(category: .food, amount: 450, date: calendar.date(byAdding: .day, value: -1, to: now)!, description: "Lunch", paymentMethod: "UPI"),
            Expense(category: .extra, amount: 1200, date: calendar.date(byAdding: .day, value: -4, to: now)!, description: "Movie tickets", paymentMethod: "Card"),
            Expense(category: .savings, amount: 10000, date: calendar.date(byAdding: .day, value: -2, to: now)!, paymentMethod: "Bank Transfer"),
            
            // Last month's expenses (for comparison)
            Expense(category: .food, amount: 2800, date: calendar.date(byAdding: .month, value: -1, to: now)!, paymentMethod: "UPI"),
            Expense(category: .rent, amount: 15000, date: calendar.date(byAdding: .month, value: -1, to: now)!, paymentMethod: "Bank Transfer"),
        ]
    }
    
    // MARK: - API Methods (Ready for backend integration)
    func loadExpenses() async {
        isLoading = true
        error = nil
        
        // TODO: Replace with actual API call
        // Example:
        // do {
        //     let response = try await ExpensesAction().call()
        //     await MainActor.run {
        //         self.expenses = response.data
        //     }
        // } catch {
        //     await MainActor.run {
        //         self.error = error.localizedDescription
        //     }
        // }
        
        // For now, simulate API delay
        try? await Task.sleep(nanoseconds: 500_000_000) // 0.5 seconds
        
        await MainActor.run {
            self.isLoading = false
        }
    }

    func loadBudget() async {
        // TODO: Replace with actual API call
        // Example:
        // let budget = try await BudgetAction().call()
        // await MainActor.run {
        //     self.monthlyBudget = budget.amount
        // }
    }
}
