//
//  File.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 05/11/25.
//

import Foundation

struct ShoppingItem: Identifiable {
    let id = UUID()
    var name: String //nome della cosa da comprare
    var isChecked: Bool = false //l'ho comprato?
}

struct ShoppingList: Identifiable {
    let id = UUID()
    var name: String //nomw liata
    var items: [ShoppingItem] = [] //all'inziio è vuota, devo metterci gli item
}
