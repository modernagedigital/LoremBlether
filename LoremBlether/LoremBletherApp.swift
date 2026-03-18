//
//  LoremBletherApp.swift
//  LoremBlether
//
//  Created by Alan Brown on 18/03/2026.
//

import SwiftUI

@main
struct LoremBletherApp: App {
    var body: some Scene {
        MenuBarExtra("LoremBlether", systemImage: "text.quote") {
            ContentView()
        }
        .menuBarExtraStyle(.window)
    }
}
