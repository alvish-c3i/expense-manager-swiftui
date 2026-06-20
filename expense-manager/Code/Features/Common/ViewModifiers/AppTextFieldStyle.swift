//
//  ViewModifier.swift
//  expense-manager
//
//  Created by Alvish on 02/01/26.
//

import SwiftUI

struct AppTextFieldStyle: ViewModifier {
    var hasError: Bool = false
    
    func body(content: Content) -> some View {
        content
           .padding()
           .background(Color(.systemGray6))
           .cornerRadius(10)
           .overlay(
               RoundedRectangle(cornerRadius: 10)
                   .stroke(hasError ? Color.red : Color.clear, lineWidth: 1)
           )
    }
}

extension View {
    func appTextFieldStyle(hasError: Bool = false) -> some View {
        modifier(AppTextFieldStyle(hasError: hasError))
    }
}
