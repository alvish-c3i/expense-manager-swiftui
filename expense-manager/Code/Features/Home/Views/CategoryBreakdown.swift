//
//  CategoryBreakdown.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct CategoryBreakdown: View {
    let expensesByCategory: [ExpenseCategory: Double]
    let totalExpenses: Double
    
    var sortedCategories: [(category: ExpenseCategory, amount: Double)] {
        expensesByCategory.map { (category: $0.key, amount: $0.value) }
            .sorted { $0.amount > $1.amount }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 16) {
            Text("Category Breakdown")
                .font(.headline)
                .foregroundColor(.primary)
            
            if sortedCategories.isEmpty {
                Text("No expenses this month")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, alignment: .center)
                    .padding()
            } else {
                ForEach(sortedCategories, id: \.category.id) { item in
                    CategoryRow(
                        category: item.category,
                        amount: item.amount,
                        percentage: totalExpenses > 0 ? (item.amount / totalExpenses) * 100 : 0
                    )
                }
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

struct CategoryRow: View {
    let category: ExpenseCategory
    let amount: Double
    let percentage: Double
    
    var body: some View {
        HStack(spacing: 12) {
            // Icon
            Image(systemName: category.icon)
                .font(.title3)
                .foregroundColor(.white)
                .frame(width: 40, height: 40)
                .background(category.color)
                .cornerRadius(8)
            
            // Category name and percentage
            VStack(alignment: .leading, spacing: 4) {
                Text(category.rawValue)
                    .font(.subheadline)
                    .fontWeight(.medium)
                Text("\(percentage, specifier: "%.1f")%")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            Spacer()
            
            // Amount
            Text("₹\(amount, specifier: "%.2f")")
                .font(.subheadline)
                .fontWeight(.semibold)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    CategoryBreakdown(
        expensesByCategory: [
            .food: 2500,
            .rent: 15000,
            .gym: 1500
        ],
        totalExpenses: 19000
    )
    .padding()
}
