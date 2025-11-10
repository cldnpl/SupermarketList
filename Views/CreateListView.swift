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
    
    @State private var newIngredient: String = ""
    @State private var items: [ShoppingItem] = []
    
    
    var body: some View {
        NavigationStack{
            VStack {
                HStack{
                    Text("Create New List")
                        .font(Font.largeTitle.bold())
                        .padding(.top, 20)
                        .padding(.leading, 10)
                    
                    Spacer()
                    
                    //MARK: -Bottone di conferma
                    
                    Button(action: {
                        let newList = ShoppingList(name: "Nuova Lista", items: items)
                        
                        //modo per aggiungerlo a My Lists
                        shoppingLists.append(newList)
                        
                        //chiusura sheet
                        showMyListView = false
                    }) {
                        Image(systemName: "checkmark.circle")
                            .font(.title)
                            .foregroundColor(.blue)
                            .padding()
                            .padding(.top, 20)
                            .padding(.leading, 20)
                    }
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
                
                List {
                    ForEach(items) { item in
                        HStack {
                            Text(item.name)
                            Spacer()
                            Image(systemName: item.isChecked ? "checkmark.circle.fill" : "cicle")
                            
                        }
                    }
                }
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
