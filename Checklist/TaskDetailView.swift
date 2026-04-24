//
//  TaskDetailView.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/25.
//
import SwiftUI

struct TaskDetailView: View {
    var task: Task

    var body: some View {
        VStack {
            Text(task.title)
                .font(.largeTitle)
                .padding()

            Text(task.isDone ? "Concluída" : "Pendente")
                .foregroundColor(task.isDone ? .green : .red)
        }
        .navigationTitle("Detalhes")
    }
}
