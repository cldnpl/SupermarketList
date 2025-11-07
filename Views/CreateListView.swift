//
//  ListView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 05/11/25.
//

import SwiftUI

struct CreateListView: View {
    @State private var searchText : String = "" //testo digitato nella barra
    var body: some View {
        NavigationStack{
            VStack {
               
            }
            .navigationTitle("Create New List") // 👈 Deve stare dentro il NavigationStack
        }
    }
    
}

#Preview {
    CreateListView()
}
