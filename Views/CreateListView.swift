//
//  ListView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 05/11/25.
//

import SwiftUI
import Firebase
import FirebaseFirestore

struct CreateListView: View {
    @Binding var shoppingLists: [ShoppingList]       // binding della lista
    @Binding var showMyListView: Bool                // binding per dismiss dello sheet
    @ObservedObject var authVM: AuthViewModel       // view model globale
    
    //stato interno della view
    @State private var newIngredient: String = ""
    @State private var items: [ShoppingItem] = []
    @State private var listName: String = "Create New List"

    
    
    var body: some View {
        NavigationStack{
            VStack {
                HStack{
                    TextField("", text: $listName)
                        .font(.largeTitle.bold())
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.leading)
                        .padding(.horizontal)

                    
                    Spacer()
                    
                
                }
                
                //MARK: -Textfield
                
                TextField("Add to the list", text: $newIngredient)
                    .onSubmit {
                        guard !newIngredient.isEmpty else {return}
                        let item = ShoppingItem(name: newIngredient)
                        items.append(item) //aggiunge come shoppingItem
                        newIngredient = ""
                    }
                    .padding()
                
                // MARK: - Lista degli ingredienti
                
                List {
                    ForEach(items) { item in
                        HStack {
                            Text(item.name)
                            Spacer()
                            Image(systemName: item.isChecked ? "checkmark.circle.fill" : "circle")
                        }
                    }
                    .onDelete { indexSet in
                        //permette di cancellare un ingrediente con swipe
                        items.remove(atOffsets: indexSet)}
                }
            }
        }
        .onDisappear {
            //onDisappear viene chiamato quando questa view sparisce (tipo quando premo il back button)
            if !items.isEmpty {
                let newList = ShoppingList(name: listName, items: items)
                shoppingLists.append(newList) //aggiunge la nuova lista alla lista globale
            }
        }
    }
}

//MARK: -Preview

#Preview {
    CreateListView(shoppingLists: .constant([]),
                   showMyListView: .constant(true),
                   authVM: AuthViewModel()
    )
}
