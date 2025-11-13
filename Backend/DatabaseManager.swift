//
//  DatabaseManager.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 07/11/25.
//

import Foundation
import FirebaseFirestore

final class DatabaseManager { // dichiara una classe chiamata DatabaseManager, che conterrà tutte le funzioni per interagire con Firestore.
    static let shared = DatabaseManager()
    private init() {}
    
    private let db = Firestore.firestore()
}

extension DatabaseManager {
    func saveUser(email: String, completion: @escaping (Bool) -> Void) {
        let userData: [String: Any] = [
            "email": email,
            "createdAt": Timestamp(date: Date())
        ]
        
        db.collection("users").document(email).setData(userData) { error in
            if let error = error {
                print("Errore salvataggio utente: \(error.localizedDescription)")
                completion(false)
            } else {
                completion(true)
            }
        }
    }
}


//MARK: -Eliminate list

// Funzione che esegue l'eliminazione effettiva su Firestore
    func deleteShoppingList(userId: String, list: ShoppingList) {
        let db = Firestore.firestore()
        
        db.collection("users").document(userId)
          .collection("shoppingLists").document(list.id.uuidString)
          .delete { error in
              if let error = error {
                  print("DBManager Error: Errore durante l'eliminazione: \(error.localizedDescription)")
              } else {
                  print("DBManager Success: Lista '\(list.name)' eliminata.")
              }
          }
    }

