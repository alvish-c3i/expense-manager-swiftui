//
//  SummaryCard.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct SummaryCard: View {
    let totalExpenses: Double
    let monthlyBudget: Double
    let remainingBudget: Double
    let budgetPercentage: Double
    
    var body: some View {
        VStack(spacing: 16) {
            // Content will go here
            // Header
            HStack {
                Text("Monthly Summary")
                    .font(.headline)
                    .foregroundColor(.primary)
                Spacer()
                Text(Date().formatted(.dateTime.month().year()))
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            Divider()
            // Total Expenses and Remaining
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Total Expenses")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("₹\(totalExpenses, specifier: "%.2f")")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.primary)
                }
                Spacer()
                VStack(alignment: .trailing, spacing: 4) {
                    Text("Remaining")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    Text("₹\(remainingBudget, specifier: "%.2f")")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(remainingBudget >= 0 ? .green : .red)
                }
            }
            // Budget Progress Bar
            VStack(alignment: .leading, spacing: 8) {
                HStack {
                    Text("Budget: ₹\(monthlyBudget, specifier: "%.2f")")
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
                        // Background
                        RoundedRectangle(cornerRadius: 8)
                            .fill(Color(.systemGray5))
                            .frame(height: 8)
                        
                        // Progress
                        RoundedRectangle(cornerRadius: 8)
                            .fill(budgetPercentage > 80 ? Color.red : Color.blue)
                            .frame(
                                width: geometry.size.width * CGFloat(budgetPercentage / 100),
                                height: 8
                            )
                    }
                }
                .frame(height: 8)
            }
        }
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(12)
        .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
        
    }
}

#Preview {
    SummaryCard(
        totalExpenses: 35000,
        monthlyBudget: 50000,
        remainingBudget: 15000,
        budgetPercentage: 70
    )
    .padding()
}
