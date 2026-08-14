//
//  SearchBarView.swift
//  CryptoApp
//
//  Created by Bhavya on 03/12/24.
//

import SwiftUI

struct SearchBarView: View {
    
    @Binding var txtSearch: String
    
    var body: some View {
        HStack {
            Image(systemName: "magnifyingglass")
                .foregroundStyle(txtSearch.isEmpty ? Color.appColorTheme.secondaryText : Color.appColorTheme.accent)

            TextField("Search by name or symbol...", text: $txtSearch)
                .foregroundStyle(Color.appColorTheme.accent)
                .autocorrectionDisabled()
                .overlay(alignment: .trailing) {
                    Image(systemName: "xmark.circle.fill")
                        .padding(8)
                        .foregroundStyle(Color.appColorTheme.accent)
                        .opacity(txtSearch.isEmpty ? 0 : 1)
                        .onTapGesture {
                            txtSearch = ""
                            self.endEditing()
                        }
                }
        }
        .font(.headline)
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.appColorTheme.background)
        .clipShape(Capsule())
        .padding(.horizontal)
        .shadow(color: Color.appColorTheme.accent.opacity(0.2), radius: 4, x: 0, y: 0)
        
    }
}

#Preview {
    SearchBarView(txtSearch: .constant(""))
}
