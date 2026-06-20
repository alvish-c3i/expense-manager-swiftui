//
//  TransactionsScreen.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct TransactionsScreen: View {
    @StateObject private var viewModel = TransactionsViewModel()
    @State private var selectedExpense: Expense? = nil  // ← ADDED THIS
    @State private var expenseToDelete: Expense? = nil  // ← ADD THIS
    @State private var showDeleteConfirmation = false
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                // Search Bar
                SearchBar(text: $viewModel.searchText)
                    .padding(.horizontal)
                    .padding(.top, 8)
                
                // Filters Summary
                if viewModel.selectedCategory != nil || viewModel.searchText.isEmpty == false {
                    FilterSummaryView(viewModel: viewModel)
                        .padding(.horizontal)
                        .padding(.top, 8)
                }
                
                // Transactions List
                if viewModel.filteredExpenses.isEmpty {
                    EmptyStateView()
                } else {
                    List {
                        ForEach(viewModel.sortedMonths, id: \.self) { month in
                            Section {
                                ForEach(viewModel.expensesByMonth[month] ?? []) { expense in
                                    TransactionRow(expense: expense)
                                        .swipeActions(edge: .trailing, allowsFullSwipe: false) {  // ← ADD THIS
                                            Button(role: .destructive) {
                                                expenseToDelete = expense          // ← Set which expense to delete
                                                showDeleteConfirmation = true      // ← Show alert (don't delete yet!)
                                            } label: {
                                                Label("Delete", systemImage: "trash")
                                            }
                                        }
                                        .onTapGesture {
                                            selectedExpense = expense
                                        }
                                }
                            } header: {
                                HStack {
                                    Text(month)
                                        .font(.headline)
                                    Spacer()
                                    Text("₹\(viewModel.expensesByMonth[month]?.reduce(0) { $0 + $1.amount } ?? 0, specifier: "%.2f")")
                                        .font(.subheadline)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                    .listStyle(.insetGrouped)
                }
            }
            .navigationTitle("Transactions")
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: {
                        viewModel.isShowingFilters.toggle()
                    }) {
                        Image(systemName: viewModel.selectedCategory != nil ? "line.3.horizontal.decrease.circle.fill" : "line.3.horizontal.decrease.circle")
                    }
                }
            }
            .refreshable {
                await viewModel.loadExpenses()
            }
            .sheet(isPresented: $viewModel.isShowingFilters) {
                FilterView(viewModel: viewModel)
            }
            .sheet(item: $selectedExpense) { expense in  // ← ADDED THIS
                AddExpenseScreen(expense: expense)  // ← Opens edit screen
            }
            .alert(
                    "Delete Expense",
                    isPresented: $showDeleteConfirmation,
                    presenting: expenseToDelete
                ) { expense in
                    Button("Delete", role: .destructive) {
                        viewModel.deleteExpense(expense)
                        expenseToDelete = nil
                    }
                    Button("Cancel", role: .cancel) {
                        expenseToDelete = nil
                    }
                } message: { expense in
                    Text("Are you sure you want to delete \(expense.category.rawValue) - ₹\(expense.amount, specifier: "%.2f")?")
                }
        }
        .onChange(of: viewModel.searchText) { _, _ in
            viewModel.applyFilters()
        }
    }
}

#Preview {
    TransactionsScreen()
}
