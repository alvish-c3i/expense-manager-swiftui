//
//  CategoryViewPicker.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

//
//  CategoryPickerView.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct CategoryPickerView: View {
    @Binding var selectedCategory: ExpenseCategory?
    @Binding var isPresented: Bool
    
    var body: some View {
        NavigationView {
            List {
                ForEach(ExpenseCategory.allCases) { category in
                    CategoryPickerRow(
                        category: category,
                        isSelected: selectedCategory?.id == category.id
                    ) {
                        selectedCategory = category
                        isPresented = false
                    }
                }
            }
            .navigationTitle("Select Category")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct CategoryPickerRow: View {
    let category: ExpenseCategory
    let isSelected: Bool
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                // Icon
                Image(systemName: category.icon)
                    .font(.title3)
                    .foregroundColor(.white)
                    .frame(width: 40, height: 40)
                    .background(category.color)
                    .cornerRadius(8)
                
                // Category name
                Text(category.rawValue)
                    .font(.body)
                    .foregroundColor(.primary)
                
                Spacer()
                
                // Checkmark if selected
                if isSelected {
                    Image(systemName: "checkmark")
                        .foregroundColor(.blue)
                }
            }
            .padding(.vertical, 4)
        }
    }
}

#Preview {
    CategoryPickerView(
        selectedCategory: .constant(.food),
        isPresented: .constant(true)
    )
}
