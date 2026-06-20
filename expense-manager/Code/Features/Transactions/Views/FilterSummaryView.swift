//
//  FilterSummaryView.swift
//  expense-manager
//
//  Created by Alvish on 05/01/26.
//

import SwiftUI

struct FilterSummaryView: View {
    @ObservedObject var viewModel: TransactionsViewModel
    
    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                if let category = viewModel.selectedCategory {
                    FilterChip(
                        title: category.rawValue,
                        icon: category.icon,
                        color: category.color
                    ) {
                        viewModel.selectedCategory = nil
                        viewModel.applyFilters()
                    }
                }
                
                if !viewModel.searchText.isEmpty {
                    FilterChip(
                        title: "Search: \(viewModel.searchText)",
                        icon: "magnifyingglass",
                        color: .blue
                    ) {
                        viewModel.searchText = ""
                        viewModel.applyFilters()
                    }
                }
            }
            .padding(.horizontal)
        }
    }
}
