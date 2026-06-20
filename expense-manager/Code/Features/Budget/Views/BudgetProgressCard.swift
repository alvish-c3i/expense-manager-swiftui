//
//  BudgetProgressCard.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct BudgetProgressCard: View {
    let monthlyBudget: Double
    let totalExpenses: Double
    let remainingBudget: Double
    let budgetPercentage: Double
    
    var body: some View {
        VStack(spacing: 16) {
            // Header
            HStack {
                Text("Monthly Budget")
                    .font(.headline)
                Spacer()
                Text(Date().formatted(.dateTime.month().year()))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Divider()
            
            // Budget Info
            HStack(spacing: 10) {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Budget")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("₹\(monthlyBudget, specifier: "%.0f")")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                
                Spacer()
                
                VStack(alignment: .center, spacing: 4) {
                    Text("Spent")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("₹\(totalExpenses, specifier: "%.0f")")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                }
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Remaining")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("₹\(remainingBudget, specifier: "%.0f")")
                        .font(.title3)
                        .fontWeight(.bold)
                        .foregroundColor(remainingBudget >= 0 ? .green : .red)
                }
            }
            
            // Progress Bar
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Progress")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Spacer()
                    Text("\(budgetPercentage, specifier: "%.1f")%")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .foregroundColor(budgetPercentage > 80 ? .red : .primary)
                }
                
                GeometryReader { geometry in
                    ZStack(alignment: .leading) {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(.systemGray5))
                            .frame(height: 12)
                        
                        RoundedRectangle(cornerRadius: 8)
                            .fill(budgetPercentage > 80 ? Color.red : Color.blue)
                            .frame(
                                width: geometry.size.width * CGFloat(budgetPercentage / 100),
                                height: 12
                            )
                    }
                }
                .frame(height: 12)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
}

#Preview {
    BudgetProgressCard(
        monthlyBudget: 50000,
        totalExpenses: 45000,
        remainingBudget: 5000,
        budgetPercentage: 90
    )
    .padding()
}
