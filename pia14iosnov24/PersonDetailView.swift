//
//  PersonDetailView.swift
//  pia14iosnov24
//
//  Created by BillU on 2025-11-24.
//

import SwiftUI

struct PersonDetailView: View {
    
    var personname : String
    
    var body: some View {
        VStack {
            Text("PERSON DETAIL \(personname)")
            
            
            NavigationLink {
                Text("Tredje vy!!")
            } label: {
                Text("Gå vidare")
            }
        }
        .navigationTitle("Info about: \(personname)")
    }
}

#Preview {
    NavigationStack {
        PersonDetailView(personname: "Testnamn")
    }
}
