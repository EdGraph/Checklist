//
//  AddTaskView.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/27.
//

import SwiftUI

struct AddTaskView: View {
    @Environment(\.dismiss) var dismiss
    @State private var text: String = ""
    
    var onSave: (Task) -> Void
    var body: some View {
        NavigationStack {
            VStack {
                TextField("Digite a tarefa", text: $text)
                    .textFieldStyle(.roundedBorder)
                    .padding()
                
                Spacer()
            }
            .navigationTitle("Nova tarefa")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        if !text.isEmpty {
                            onSave(Task(title: text))
                            dismiss()
                        }
                    }
                }
            }
        }
    }
}


