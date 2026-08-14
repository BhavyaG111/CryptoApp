//
//  CryptoAppApp.swift
//  CryptoApp
//
//  Created by Bhavya on 18/11/24.
//

import SwiftUI

@main
struct CryptoAppApp: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
//            ContentView()
//                .environment(\.managedObjectContext, persistenceController.container.viewContext)
            LaunchScreenView()
//            DispatchQueue.main.asyncAfter(deadline: .now() + 2.0, execute: {
//               HomeView(viewModel: HomeViewModel())
//            }
        }
    }
}
