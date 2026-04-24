//
//  ChecklistModel.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/24.
//

import Foundation
import SwiftData

@Model
class ChecklistModel: Identifiable {
    var title: String
    var value: Int
    
    init(title: String, value: Int) {
        self.title = title
        self.value = value
    }
}
