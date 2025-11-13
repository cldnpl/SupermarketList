//
//  File.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 06/11/25.
//
import SwiftUI
import Foundation
import FirebaseAuth
import FirebaseFirestore
import Combine

final class AuthViewModel: ObservableObject {
    // proprietà legate alla UI
    @Published var email: String = "" // email come String non opzionale
    @Published var password: String = "" // password come String non opzionale
    @Published var user: String? = nil // Email dell'utente loggato oppure nil
    @Published var errorMessage: String? = nil
    @Published var isLoading = false // Stato di caricamento di qualcosa
    private var handle: AuthStateDidChangeListenerHandle?
    
    init() {
        // listener per auth state persistente
        handle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            DispatchQueue.main.async {
                // Salvo solo la mail dell'utente loggato
                self?.user = user?.email
            }
        }
    }
    
    deinit {
        if let handle = handle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }
    
    // MARK: - Login
    func signIn(completion: ((Bool) -> Void)? = nil) {
        // Controlla che email e password siano stati inseriti
        guard !email.isEmpty && !password.isEmpty else {
            self.errorMessage = "Inserisci email e password"
            completion?(false)
            return
        }
        
        isLoading = true
        errorMessage = nil
        
        Auth.auth().signIn(withEmail: email, password: password) { [weak self] (result: AuthDataResult?, error: Error?) in
            DispatchQueue.main.async {
                self?.isLoading = false // login terminato (successo o errore)
                
                if let error = error {
                    // errore nel login
                    self?.errorMessage = error.localizedDescription
                    completion?(false)
                } else {
                    // login ok: salvo la sola email dell'utente
                    self?.user = result?.user.email
                    completion?(true)
                }
            }
        }
    }
    
    //MARK: -Register
    func register(completion: ((Bool)->Void)? = nil) {
        guard !email.isEmpty && !password.isEmpty else {
            self.errorMessage = "Inserisci email e password"
            completion?(false)
            return
        }
        isLoading = true //se il register va bene
        errorMessage = nil //se il register va bene
        
        Auth.auth().createUser(withEmail: email, password: password) {[weak self] result, error in
            DispatchQueue.main.async {
                self?.isLoading = false // la registrazione è terminata quindi stop loading
                
                if let error = error { //se ci sta un errore
                    self?.errorMessage = error.localizedDescription //fai uscire errorMessage se c'è errore
                    completion?(false)
                } else { //se non c'è errore
                    self?.user = result?.user.email //salva result?user in user (Firebase user)
                    completion?(true) //è ANDATO TUTTO OK! :)
                }
            }
        }
    }
    // MARK: - Logout
    
    func signOut() {
        do {
            try Auth.auth().signOut()  // 🔹 tenta di disconnettere l’utente da Firebase
            self.user = nil            // 🔹 resetta la variabile utente: ora non è loggato
        } catch {
            self.errorMessage = error.localizedDescription // 🔹 se fallisce, mostra l’errore
        }
    }
}




