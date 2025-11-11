//
//  ListDetailView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 11/11/25.
//

import SwiftUI

struct ListDetailView: View {
    var shoppingList: ShoppingList //riceve la lista selezionata
    
    var body: some View {
        VStack(alignment: .leading) {
            Text(shoppingList.name)
                .padding(.horizontal)
                .font(.largeTitle)
                .bold()
                .padding(.bottom, 10)
            
            if shoppingList.items.isEmpty {
                Text("No items in this list")
                    .foregroundColor(.gray)
                    .padding(.top, 50)
            }else{
                List(shoppingList.items) {item in HStack {
                    Text(item.name)
                    Spacer()
                    Image(systemName: item.isChecked ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(item.isChecked ? .green : .gray)
                }}
            }
            
        }
    }
}

#Preview {
    ListDetailView(shoppingList: ShoppingList(name: "", items: []))
}

