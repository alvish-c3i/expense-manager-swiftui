//
//  AddExpenseViewModel.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

//
//  AddExpenseViewModel.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import Foundation
import SwiftUI

class AddExpenseViewModel: ObservableObject {
    var expenseToEdit: Expense? = nil  // Stores expense being edited
    var isEditMode: Bool { expenseToEdit != nil }  // Checks if editing
    
    @Published var selectedCategory: ExpenseCategory? = nil
    @Published var amount: String = ""
    @Published var description: String = ""
    @Published var selectedDate: Date = Date()
    @Published var paymentMethod: String = "Cash"
    
    @Published var isShowingCategoryPicker = false
    @Published var isShowingPaymentMethodPicker = false
    @Published var isShowingDatePicker = false
    @Published var isLoading = false
    @Published var error: String? = nil
    
    var isFormValid: Bool {
        selectedCategory != nil &&
        !amount.isEmpty &&
        amountAsDouble != nil &&
        amountAsDouble! > 0
    }
    var amountAsDouble: Double? {
        Double(amount.replacingOccurrences(of: ",", with: ""))
    }
    let paymentMethods = ["Cash", "UPI", "Card", "Bank Transfer", "Auto Debit"]
    
    init(expense: Expense? = nil) {  // ← CHANGED: Added optional parameter
        if let expense = expense {  // ← ADDED: Check if expense provided
            // Edit mode - pre-fill form
            self.expenseToEdit = expense  // ← ADDED: Store expense
            self.selectedCategory = expense.category  // ← ADDED: Pre-fill category
            self.amount = String(format: "%.2f", expense.amount)  // ← ADDED: Pre-fill amount
            self.description = expense.description ?? ""  // ← ADDED: Pre-fill description
            self.selectedDate = expense.date  // ← ADDED: Pre-fill date
            self.paymentMethod = expense.paymentMethod  // ← ADDED: Pre-fill payment method
        }
    }
    
    func resetForm() {
        selectedCategory = nil
        amount = ""
        description = ""
        selectedDate = Date()
        paymentMethod = "Cash"
        error = nil
    }
    
    func submitExpense() async {
        guard isFormValid else {
            error = "Please fill all required fields"
            return
        }
        
        guard let category = selectedCategory,
              let amountValue = amountAsDouble else {
            return
        }
        
        isLoading = true
        error = nil
        // Create expense object
        let expense: Expense
            
            if let existingExpense = expenseToEdit {  // ← Check if editing
                // Edit mode - update existing expense
                expense = Expense(
                    id: existingExpense.id,  // ← Keep same ID (important!)
                    category: category,
                    amount: amountValue,
                    date: selectedDate,
                    description: description.isEmpty ? nil : description,
                    paymentMethod: paymentMethod
                )
            } else {
                // Add mode - create new expense
                expense = Expense(
                    category: category,
                    amount: amountValue,
                    date: selectedDate,
                    description: description.isEmpty ? nil : description,
                    paymentMethod: paymentMethod
                )
            }
        
        // TODO: Replace with actual API call
        // Example:
        // do {
        //     try await AddExpenseAction(expense: expense).call()
        //     await MainActor.run {
        //         self.resetForm()
        //         // Navigate back or show success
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
            // In real app, this would be handled by navigation
            print("Expense added: \(expense.formattedAmount)")
        }
    }
}
