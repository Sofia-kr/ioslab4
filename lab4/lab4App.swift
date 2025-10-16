//
//  lab4App.swift
//  lab4
//
//  Created by ІПЗ-31/2 on 16.10.2025.
//

import SwiftUI

@main
struct lab4App: App {
    let persistenceController = PersistenceController.shared

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(\.managedObjectContext, persistenceController.container.viewContext)
        }
    }
}
