//
//  CategoryBudgetRow.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct CategoryBudgetRow: View {
    let category: ExpenseCategory
    @Binding var budgetAmount: String
    let spent: Double
    let budget: Double
    let percentage: Double
    
    var remaining: Double {
        budget - spent
    }
    
    var body: some View {
        VStack(spacing: 12) {
            // Category Header
            HStack {
                Image(systemName: category.icon)
                    .foregroundColor(.white)
                    .frame(width: 36, height: 36)
                    .background(category.color)
                    .cornerRadius(8)
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(category.rawValue)
                        .font(.subheadline)
                        .fontWeight(.medium)
                    if budget > 0 {
                        Text("\(percentage, specifier: "%.1f")% used")
                            .font(.caption2)
                            .foregroundColor(.secondary)
                    }
                }
                
                Spacer()
            }
            
            // Budget Input
            HStack {
                Text("Budget:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                TextField("0", text: $budgetAmount)
                    .keyboardType(.decimalPad)
                    .textFieldStyle(.roundedBorder)
                    .frame(maxWidth: 100)
                Text("₹")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
            
            // Progress if budget is set
            if budget > 0 {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("Spent: ₹\(spent, specifier: "%.2f")")
                            .font(.caption)
                        Text("Remaining: ₹\(remaining, specifier: "%.2f")")
                            .font(.caption)
                            .foregroundColor(remaining >= 0 ? .green : .red)
                    }
                    
                    Spacer()
                }
                
                // Progress Bar
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 4)
                            .fill(Color(.systemGray5))
                            .frame(height: 6)
                        
                        RoundedRectangle(cornerRadius: 4)
                            .fill(percentage > 80 ? Color.red : category.color)
                            .frame(
                                width: geometry.size.width * CGFloat(min(percentage / 100, 1)),
                                height: 6
                            )
                    }
                }
                .frame(height: 6)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    CategoryBudgetRow(
        category: .food,
        budgetAmount: .constant("5000"),
        spent: 2500,
        budget: 5000,
        percentage: 50
    )
    .padding()
}
