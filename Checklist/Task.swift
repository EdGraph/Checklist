//
//  Task.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/24.
//

import Foundation

struct Task: Identifiable {
    let id = UUID()
    var title: String
    var isDone: Bool = false
}
