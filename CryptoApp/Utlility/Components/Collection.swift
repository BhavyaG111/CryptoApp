//
//  Collection.swift
//  CryptoApp
//
//  Created by Bhavya on 30/11/24.
//

import Foundation
import SwiftUI

struct CollectionView<Content: View>: View {
    var arrayCount: Int
    let content: (_ index: Int) -> Content
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ForEach(0..<getDimesion().0) { index in
                    HStack {
                        Spacer()
                        ForEach(index * 2..<(index * 2) + 2) { index2 in
                            content(index2)
                            Spacer()
                        }
                    }
                }
                if getDimesion().1 {
                    HStack {
                        Spacer()
                        content(arrayCount - 1)
                        Spacer()
                        content(arrayCount - 1)
                            .hidden()
                        Spacer()
                    }
                }
                Spacer()
            }
        }
    }
    
    func getDimesion() -> (Int, Bool) {
        var toReturn = (0, false)
        if arrayCount.isMultiple(of: 2) {
            toReturn = (arrayCount / 2, false)
        }else {
            toReturn = ((arrayCount - 1) / 2, true)
        }
        return toReturn
    }
}
