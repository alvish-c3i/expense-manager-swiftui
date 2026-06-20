//
//  BudgetScreen.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct BudgetScreen: View {
    @StateObject private var viewModel = BudgetViewModel()
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Monthly Budget Progress Card
                    BudgetProgressCard(
                        monthlyBudget: viewModel.monthlyBudgetDouble,
                        totalExpenses: viewModel.totalExpensesThisMonth,
                        remainingBudget: viewModel.remainingBudget,
                        budgetPercentage: viewModel.budgetPercentage
                    )
                    .padding(.horizontal)
                    .padding(.top)
                    
                    // Monthly Budget Input Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Set Monthly Budget")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        HStack {
                            Text("Total Monthly Budget:")
                                .font(.subheadline)
                            Spacer()
                            HStack {
                                Text("₹")
                                    .foregroundColor(.secondary)
                                TextField("50000", text: $viewModel.monthlyBudget)
                                    .keyboardType(.decimalPad)
                                    .textFieldStyle(.roundedBorder)
                                    .frame(maxWidth: 150)
                            }
                        }
                        .padding(.horizontal)
                    }
                    .padding(.vertical)
                    .background(Color(.systemBackground))
                    .cornerRadius(12)
                    .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
                    .padding(.horizontal)
                    
                    // Category Budgets Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Category Budgets")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        ForEach(ExpenseCategory.allCases) { category in
                            let spent = viewModel.expensesByCategory[category] ?? 0
                            let budgetAmount = viewModel.getCategoryBudget(category)
                            let budget = Double(budgetAmount.replacingOccurrences(of: ",", with: "")) ?? 0
                            let percentage = budget > 0 ? (spent / budget) * 100 : 0
                            
                            CategoryBudgetRow(
                                category: category,
                                budgetAmount: Binding(
                                    get: { viewModel.getCategoryBudget(category) },
                                    set: { viewModel.updateCategoryBudget(category, amount: $0) }
                                ),
                                spent: spent,
                                budget: budget,
                                percentage: percentage
                            )
                            .padding(.horizontal)
                        }
                    }
                    .padding(.bottom)
                    
                    // Error Message
                    if let error = viewModel.error {
                        Text(error)
                            .font(.caption)
                            .foregroundColor(.red)
                            .padding(.horizontal)
                    }
                    
                    // Save Button
                    Button(action: {
                        Task {
                            await viewModel.saveBudget()
                            if viewModel.error == nil {
                                dismiss()
                            }
                        }
                    }) {
                        HStack {
                            if viewModel.isLoading {
                                ProgressView()
                                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
                            } else {
                                Text("Save Budget")
                                    .fontWeight(.semibold)
                            }
                        }
                        .frame(maxWidth: .infinity)
                        .frame(height: 50)
                        .background(viewModel.isLoading ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(10)
                    }
                    .padding(.horizontal)
                    .padding(.bottom)
                    .disabled(viewModel.isLoading)
                }
            }
            .navigationTitle("Budget")
            .navigationBarTitleDisplayMode(.large)
        }
    }
}

#Preview {
    BudgetScreen()
}
