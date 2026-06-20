//
//  RecentTransactions.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

//
//  RecentTransactions.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct RecentTransactions: View {
    let expenses: [Expense]
    var onTransactionTap: ((Expense) -> Void)? = nil
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            HStack {
                Text("Recent Transactions")
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                if !expenses.isEmpty {
                    NavigationLink(destination: TransactionsScreen()) {
                        Text("See All")
                            .navigationTitle("Transactions")
                    }
                    .font(.subheadline)
                }
            }
            
            if expenses.isEmpty {
                Text("No transactions yet")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
            } else {
                ForEach(expenses) { expense in
                    TransactionRow(expense: expense)
                        .onTapGesture {
                            onTransactionTap?(expense)
                        }
                    
                    if expense.id != expenses.last?.id {
                        Divider()
                            .padding(.leading, 56)
                    }
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct TransactionRow: View {
    let expense: Expense
    
    var body: some View {
        HStack(spacing: 12) {
            // Category Icon
            Image(systemName: expense.category.icon)
                .font(.title3)
                .foregroundColor(.white)
                .frame(width: 44, height: 44)
                .background(expense.category.color)
                .cornerRadius(10)
            
            // Transaction Details
            VStack(alignment: .leading, spacing: 4) {
                Text(expense.category.rawValue)
                    .font(.subheadline)
                    .fontWeight(.medium)
                
                HStack(spacing: 8) {
                    Text(expense.shortDate)
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    if let description = expense.description {
                        Text("•")
                            .foregroundColor(.secondary)
                        Text(description)
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .lineLimit(1)
                    }
                }
            }
            
            Spacer()
            
            // Amount
            VStack(alignment: .trailing, spacing: 4) {
                Text(expense.formattedAmount)
                    .font(.subheadline)
                    .fontWeight(.semibold)
                Text(expense.paymentMethod)
                    .font(.caption2)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    RecentTransactions(
        expenses: [
            Expense(category: .food, amount: 2500, description: "Grocery shopping"),
            Expense(category: .gym, amount: 1500, description: "Monthly membership")
        ]
    )
    .padding()
}
