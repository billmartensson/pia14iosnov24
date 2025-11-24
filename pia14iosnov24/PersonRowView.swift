//
//  PersonRowView.swift
//  pia14iosnov24
//
//  Created by BillU on 2025-11-24.
//

import SwiftUI

struct PersonRowView: View {
    
    var personname : String
    
    var body: some View {
        VStack {
            Text("Namn är \(personname)")
            Text("Rad under")
        }
        .frame(height: 80)
        .frame(maxWidth: .infinity)
        .background(Color.yellow)
    }
    
    
}

#Preview {
    PersonRowView(personname: "Testnamn")
}
#Preview {
    PersonRowView(personname: "Testnamnsomärjättelångt")
}

