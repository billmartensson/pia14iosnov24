//
//  ContentView.swift
//  pia14iosnov24
//
//  Created by BillU on 2025-11-24.
//

import SwiftUI

struct ContentView: View {
    
    @State var people = ["Arne", "Bertil", "Caesar"]
    
    @State var showfancyview = false
    
    var body: some View {
        
        NavigationStack {
            VStack {
                NavigationLink {
                    Text("Hej")
                } label: {
                    Text("Go to person")
                }
                
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                Text("Hello, world!")
                    
                Button("Add person") {
                    people.append("David")
                }

                List(people, id: \.self) { person in
                    NavigationLink {
                        PersonDetailView(personname: person)
                    } label: {
                        PersonRowView(personname: person)
                    }
                    
                }
                .listStyle(.plain)
                
                Button("Show fancy view") {
                    showfancyview = true
                }
            }
            .navigationDestination(isPresented: $showfancyview) {
                Text("THIS IS FANCY VIEW")
            }
            .navigationTitle("List of people")
            .toolbar {
                Button("AAA") {
                    
                }
                Button("BBB") {
                    
                }
            }
            //.navigationBarTitle("Hello")

            
        }
        
        
    }
}

#Preview {
    ContentView()
}
