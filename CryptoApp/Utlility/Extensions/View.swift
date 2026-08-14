//
//  View.swift
//  CryptoApp
//
//  Created by Bhavya on 04/12/24.
//

import Foundation
import SwiftUI

extension View {
    
    func endEditing() {
        UIApplication.shared.sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
