//
//  ChecklistApp.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/24.
//

import SwiftData
import SwiftUI

@main
struct ChecklistApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
                .modelContainer(for: ChecklistModel.self)
        }
        
    }
}
