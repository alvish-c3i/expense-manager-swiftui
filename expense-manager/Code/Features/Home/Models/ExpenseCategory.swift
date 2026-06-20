//
//  ExpenseCategory.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//
import Foundation
import SwiftUI

enum ExpenseCategory: String, CaseIterable, Codable, Identifiable {
    case food = "Food"
    case gym = "Gym"
    case fuel = "Fuel"
    case bikeMaintenance = "Bike Maintenance"
    case rent = "Rent"
    case investmentSIP = "Investment SIP"
    case loanEMI = "Loan EMI"
    case savings = "Savings"
    case extra = "Extra Expenses"
    
    var id: String { rawValue }
    
    var icon: String {
        switch self {
        case .food: return "fork.knife"
        case .gym: return "figure.run"
        case .fuel: return "fuelpump.fill"
        case .bikeMaintenance: return "bicycle"
        case .rent: return "house.fill"
        case .investmentSIP: return "chart.line.uptrend.xyaxis"
        case .loanEMI: return "creditcard.fill"
        case .savings: return "banknote.fill"
        case .extra: return "ellipsis.circle.fill"
        }
    }
    
    var color: Color {
        switch self {
        case .food: return .orange
        case .gym: return .red
        case .fuel: return .blue
        case .bikeMaintenance: return .green
        case .rent: return .purple
        case .investmentSIP: return .mint
        case .loanEMI: return .pink
        case .savings: return .green
        case .extra: return .gray
        }
    }
    var isRecurring: Bool {
        switch self {
        case .rent, .investmentSIP, .loanEMI:
            return true
        default:
            return false
        }
    }
}
