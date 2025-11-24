//
//  TODOView.swift
//  pia14iosnov24
//
//  Created by BillU on 2025-11-24.
//

import SwiftUI

struct Todoitem : Identifiable {
    let id = UUID()
    let name : String
    var isDone = false
}


struct TODOView: View {
    
    @State var addtodotext = ""
    
    @State var todolist = [
        Todoitem(name: "Köp mjölk"),
        Todoitem(name: "Bygg hus")
    ]
    
    func addtodo() {
        let newtodo = Todoitem(name: addtodotext)
        
        todolist.append(newtodo)
        
        addtodotext = ""
    }
    
    func changedone(changingtodo : Todoitem) {
        
        /*
        let todoindex = todolist.firstIndex(where: { $0.id == changingtodo.id })
        
        if todoindex != nil {
            todolist[todoindex!].isDone.toggle()
        }
        */
        
        if let todoindex = todolist.firstIndex(where: { $0.id == changingtodo.id }) {
            
            todolist[todoindex].isDone.toggle()
        }
                
    }
    
    
    
    var body: some View {
        NavigationStack {
            VStack {
                
                HStack {
                    TextField("Add todo" , text: $addtodotext)
                    
                    Button("Add") {
                        addtodo()
                    }
                }
                .padding(.horizontal, 16)
                
                List($todolist, editActions: .delete) { $todothing in
                    
                    Button(action: {
                        changedone(changingtodo: todothing)
                    }) {
                        HStack {
                            Text(todothing.name)
                            
                            Spacer()
                            
                            if todothing.isDone {
                                Text("X")
                            }
                        }
                    }
                    
                    
                }
                
            }
            .navigationTitle("TODO")
        }
    }
}

#Preview {
    TODOView()
}
