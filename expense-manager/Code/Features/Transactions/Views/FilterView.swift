//
//  FilterView.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct FilterView: View {
    @ObservedObject var viewModel: TransactionsViewModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                // Category Filter
                Section {
                    Picker("Category", selection: $viewModel.selectedCategory) {
                        Text("All Categories").tag(nil as ExpenseCategory?)
                        ForEach(ExpenseCategory.allCases) { category in
                            HStack {
                                Image(systemName: category.icon)
                                    .foregroundColor(category.color)
                                Text(category.rawValue)
                            }
                            .tag(category as ExpenseCategory?)
                        }
                    }
                    .pickerStyle(.menu)
                } header: {
                    Text("Filter by Category")
                }
                
                // Month Filter
                Section {
                    DatePicker(
                        "Month",
                        selection: $viewModel.selectedMonth,
                        displayedComponents: .date
                    )
                    .datePickerStyle(.compact)
                } header: {
                    Text("Filter by Month")
                }
                
                // Clear Filters
                Section {
                    Button("Clear All Filters", role: .destructive) {
                        viewModel.clearFilters()
                        dismiss()
                    }
                }
            }
            .navigationTitle("Filters")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Apply") {
                        viewModel.applyFilters()
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    FilterView(viewModel: TransactionsViewModel())
}
