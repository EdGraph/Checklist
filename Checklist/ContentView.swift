//
//  ContentView.swift
//  Checklist
//
//  Created by GraphEdge on 2026/04/24.
//

import SwiftUI

struct ContentView: View {
    @State private var items: [Task] = []
    @State private var text: String = ""
    @State private var showOnlyDone = false
    var filteredItems: [Task] {
        showOnlyDone ? items.filter { $0.isDone } : items
    }
    @State private var showingAddSheet = false
    

    var body: some View {
        NavigationStack {
            VStack {
                
             
               
                List {
                    ForEach(filteredItems) { item in
                        HStack {
                            Button(action: {
                                if let index = items.firstIndex(where: { $0.id == item.id}) {
                                    items[index].isDone.toggle()
                                }
                            }) {
                                Image(systemName: item.isDone ? "checkmark.circle.fill" : "circle")
                                    .foregroundColor(item.isDone ? .green : .gray)
                            }
                            
                            NavigationLink(destination: TaskDetailView(task: item)) {
                                Text(item.title)
                                    .strikethrough(item.isDone)
                            }
                        }
                    }
                    .onDelete(perform: deleteItem)
                }
                
                Button(showOnlyDone ? "Mostrar todas" : "Só concluidas") {
                    showOnlyDone.toggle()
                }
            }
            .sheet(isPresented: $showingAddSheet) {
                AddTaskView { newTask in
                    items.append(newTask)
                }
            }
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                    }
                }
            }
            .navigationTitle("Checklist")
        }
    }
    
    func deleteItem(at offsets: IndexSet) {
        let idsToDelete = offsets.map { filteredItems[$0].id }
        items.removeAll { idsToDelete.contains($0.id)}
        
    }
    
    func pendingTasks(from tasks: [Task]) -> [Task] {
        tasks.filter { !$0.isDone }.sorted { $0.title < $1.title}
    }
}

#Preview {
    ContentView()
}
