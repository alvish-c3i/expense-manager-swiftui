//
//  Budget.swift
//  expense-manager
//
//  Created by Alvish on 12/01/26.
//

import Foundation

struct Budget: Identifiable, Codable {
    let id: String
    var monthlyBudget: Double
    var categoryBudgets: [ExpenseCategory: Double]
    var updatedAt: Date
    
    init(
        id: String = UUID().uuidString,
        monthlyBudget: Double,
        categoryBudgets: [ExpenseCategory: Double] = [:],
        updatedAt: Date = Date()
    ) {
        self.id = id
        self.monthlyBudget = monthlyBudget
        self.categoryBudgets = categoryBudgets
        self.updatedAt = updatedAt
    }
    
    // Helper to get category budget
    func budgetForCategory(_ category: ExpenseCategory) -> Double {
        categoryBudgets[category] ?? 0
    }
    
    // Helper to get total category budgets
    var totalCategoryBudgets: Double {
        categoryBudgets.values.reduce(0, +)
    }
}
