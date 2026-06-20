//
//  Expense.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import Foundation

struct Expense: Identifiable, Codable {
    let id: String
    let category: ExpenseCategory
    let amount: Double
    let date: Date
    let description: String?
    let paymentMethod: String
    
    init(
        id: String = UUID().uuidString,
        category: ExpenseCategory,
        amount: Double,
        date: Date = Date(),
        description: String? = nil,
        paymentMethod: String = "Cash"
    ) {
        self.id = id
        self.category = category
        self.amount = amount
        self.date = date
        self.description = description
        self.paymentMethod = paymentMethod
    }
    
    var formattedAmount: String {
        String(format: "₹%.2f", amount)
    }
    
    var formattedDate: String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .none
        return formatter.string(from: date)
    }
    var shortDate: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d"
        return formatter.string(from: date)
    }
}
