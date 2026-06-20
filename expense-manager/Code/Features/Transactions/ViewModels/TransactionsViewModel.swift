//
//  TransactionsViewModel.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import Foundation
import SwiftUI

class TransactionsViewModel: ObservableObject {
    // MARK: - Published Properties
    @Published var expenses: [Expense] = []
    @Published var filteredExpenses: [Expense] = []
    @Published var searchText: String = ""
    @Published var selectedCategory: ExpenseCategory? = nil
    @Published var selectedMonth: Date = Date()
    @Published var isLoading: Bool = false
    @Published var error: String? = nil
    @Published var isShowingFilters: Bool = false
    
    // MARK: - Computed Properties
    var totalAmount: Double {
        filteredExpenses.reduce(0) { $0 + $1.amount }
    }
    
    var expensesByMonth: [String: [Expense]] {
        Dictionary(grouping: filteredExpenses) { expense in
            expense.date.formatted(.dateTime.year().month())
        }
    }
    
    var sortedMonths: [String] {
        expensesByMonth.keys.sorted(by: >)  // Newest first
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
            // This month
            Expense(category: .food, amount: 2500, date: now, description: "Grocery shopping", paymentMethod: "UPI"),
            Expense(category: .gym, amount: 1500, date: calendar.date(byAdding: .day, value: -2, to: now)!, description: "Monthly membership", paymentMethod: "Card"),
            Expense(category: .fuel, amount: 1200, date: calendar.date(byAdding: .day, value: -5, to: now)!, paymentMethod: "Cash"),
            Expense(category: .rent, amount: 15000, date: calendar.date(byAdding: .day, value: -1, to: now)!, description: "Monthly rent", paymentMethod: "Bank Transfer"),
            
            // Last month
            Expense(category: .food, amount: 2800, date: calendar.date(byAdding: .month, value: -1, to: now)!, paymentMethod: "UPI"),
            Expense(category: .rent, amount: 15000, date: calendar.date(byAdding: .month, value: -1, to: now)!, paymentMethod: "Bank Transfer"),
            Expense(category: .gym, amount: 1500, date: calendar.date(byAdding: .month, value: -1, to: now)!, paymentMethod: "Card"),
        ]
        
        applyFilters()
    }
    
    // MARK: - Filtering
    func applyFilters() {
        var result = expenses
        
        // Search filter
        if !searchText.isEmpty {
            result = result.filter { expense in
                expense.category.rawValue.localizedCaseInsensitiveContains(searchText) ||
                (expense.description?.localizedCaseInsensitiveContains(searchText) ?? false) ||
                expense.paymentMethod.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        // Category filter
        if let category = selectedCategory {
            result = result.filter { $0.category == category }
        }
        
        // Month filter
        result = result.filter { expense in
            Calendar.current.isDate(expense.date, equalTo: selectedMonth, toGranularity: .month)
        }
        
        // Sort by date (newest first)
        filteredExpenses = result.sorted { $0.date > $1.date }
    }
    
    func clearFilters() {
        searchText = ""
        selectedCategory = nil
        selectedMonth = Date()
        applyFilters()
    }
    
    // MARK: - API Methods
    func loadExpenses() async {
        isLoading = true
        error = nil
        
        // TODO: Replace with actual API call
        try? await Task.sleep(nanoseconds: 500_000_000)
        
        await MainActor.run {
            self.isLoading = false
            self.applyFilters()
        }
    }
    
    func deleteExpense(_ expense: Expense) {
            // Remove from expenses array
            expenses.removeAll { $0.id == expense.id }
            
            // Re-apply filters to update filtered list
            applyFilters()
            
            // TODO: Replace with actual API call
            // Example:
            // Task {
            //     do {
            //         try await DeleteExpenseAction(expenseId: expense.id).call()
            //         await MainActor.run {
            //             expenses.removeAll { $0.id == expense.id }
            //             applyFilters()
            //         }
            //     } catch {
            //         // Handle error
            //     }
            // }
        }
}
