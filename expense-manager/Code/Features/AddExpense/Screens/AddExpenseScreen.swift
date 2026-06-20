//
//  AddExpenseScreen.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

//
//  AddExpenseScreen.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct AddExpenseScreen: View {
    @StateObject private var viewModel = AddExpenseViewModel()
    @Environment(\.dismiss) private var dismiss
    
    init() {
        _viewModel = StateObject(wrappedValue: AddExpenseViewModel())
    }
        
        // ← ADDED: Initializer for Edit mode
    init(expense: Expense) {
        _viewModel = StateObject(wrappedValue: AddExpenseViewModel(expense: expense))
    }
    
    var body: some View {
        NavigationView {
            Form {
                // Category Section
                Section {
                    Button(action: {
                        viewModel.isShowingCategoryPicker = true
                    }) {
                        HStack {
                            if let category = viewModel.selectedCategory {
                                Image(systemName: category.icon)
                                    .foregroundColor(.white)
                                    .frame(width: 28, height: 28)
                                    .background(category.color)
                                    .cornerRadius(6)
                                Text(category.rawValue)
                                    .foregroundColor(.primary)
                                    .font(.body)
                            } else {
                                Text("Select Category")
                                    .foregroundColor(.secondary)
                                    .font(.body)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption2)
                        }
                    }
                } header: {
                    Text("Category")
                        .font(.caption)
                        .textCase(.uppercase)
                }
                
                // Amount Section
                Section {
                    HStack {
                        Text("₹")
                            .foregroundColor(.secondary)
                            .font(.body)
                        TextField("0.00", text: $viewModel.amount)
                            .keyboardType(.decimalPad)
                            .font(.body)
                    }
                } header: {
                    Text("Amount")
                        .font(.caption)
                        .textCase(.uppercase)
                } footer: {
                    if let error = viewModel.error, viewModel.amount.isEmpty {
                        Text(error)
                            .foregroundColor(.red)
                            .font(.caption)
                    }
                }
                
                // Date Section - Compact Button Style
                Section {
                    Button(action: {
                        viewModel.isShowingDatePicker = true
                    }) {
                        HStack {
                            Text("Date")
                                .foregroundColor(.secondary)
                                .font(.body)
                            Spacer()
                            Text(viewModel.selectedDate.formatted(date: .abbreviated, time: .omitted))
                                .foregroundColor(.primary)
                                .font(.body)
                            Image(systemName: "chevron.right")
                                .foregroundColor(.primary)
                                .font(.caption2)
                        }
                    }
                } header: {
                    Text("Date")
                        .font(.caption)
                        .textCase(.uppercase)
                }
                
                // Description Section
                Section {
                    TextField("Add description (optional)", text: $viewModel.description, axis: .vertical)
                        .lineLimit(3...6)
                        .font(.body)
                } header: {
                    Text("Description")
                        .font(.caption)
                        .textCase(.uppercase)
                }
                // Payment Method Section - Button Style (Compact)
                Section {
                    Button(action: {
                        viewModel.isShowingPaymentMethodPicker = true
                    }) {
                        HStack {
                            Text("Payment Method")
                                .foregroundColor(.secondary)
                                .font(.body)
                            Spacer()
                            Text(viewModel.paymentMethod)
                                .foregroundColor(.primary)
                                .font(.body)
                            Image(systemName: "chevron.right")
                                .foregroundColor(.primary)
                                .font(.caption2)
                        }
                    }
                } header: {
                    Text("Payment Method")
                        .font(.caption)
                        .textCase(.uppercase)
                }
            }
            .navigationTitle(viewModel.isEditMode ? "Edit Expense" : "Add Expense")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") {
                        dismiss()
                    }
                    .font(.body)
                }
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(viewModel.isEditMode ? "Update" : "Save") {
                        Task {
                            await viewModel.submitExpense()
                            if viewModel.error == nil {
                                dismiss()
                            }
                        }
                    }
                    .disabled(!viewModel.isFormValid || viewModel.isLoading)
                    .font(.body)
                    .foregroundColor(!viewModel.isFormValid || viewModel.isLoading ? nil : .blue)
                }
            }
            .overlay {
                if viewModel.isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                }
            }
        }
        .sheet(isPresented: $viewModel.isShowingCategoryPicker) {
            CategoryPickerView(
                selectedCategory: $viewModel.selectedCategory,
                isPresented: $viewModel.isShowingCategoryPicker
            )
        }
        .sheet(isPresented: $viewModel.isShowingDatePicker) {
            NavigationView {
                DatePicker(
                    "Select Date",
                    selection: $viewModel.selectedDate,
                    displayedComponents: .date
                )
                .datePickerStyle(.graphical)
                .navigationTitle("Select Date")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            viewModel.isShowingDatePicker = false
                        }
                    }
                }
            }
            .presentationDetents([.medium])  // Half screen height
        }
        .sheet(isPresented: $viewModel.isShowingPaymentMethodPicker) {
            NavigationView {
                VStack {
                    Picker("Payment Method", selection: $viewModel.paymentMethod) {
                        ForEach(viewModel.paymentMethods, id: \.self) { method in
                            Text(method).tag(method)
                        }
                    }
                    .pickerStyle(.wheel)
                    .frame(height: 150)  // Compact wheel height
                }
                .navigationTitle("Payment Method")
                .navigationBarTitleDisplayMode(.inline)
                .toolbar {
                    ToolbarItem(placement: .navigationBarTrailing) {
                        Button("Done") {
                            viewModel.isShowingPaymentMethodPicker = false
                        }
                    }
                }
            }
            .presentationDetents([.height(250)])  // Custom height for wheel
        }
    }
}

#Preview {
    AddExpenseScreen()
}
