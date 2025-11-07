//
//  MockAuthViewModel.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 06/11/25.
//

import Foundation
import SwiftUI
import Combine

final class MockAuthViewModel: ObservableObject {
    @Published var email: String = ""        // campo email per la Preview
    @Published var password: String = ""     // campo password per la Preview
    @Published var user: String? = nil       // utente loggato o no
    @Published var errorMessage: String? = nil
    @Published var isLoading = false
    
    func signIn(completion: ((Bool) -> Void)? = nil) {
            // simulazione login
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.user = self.email
                completion?(true)
            }
        }

        func register(completion: ((Bool) -> Void)? = nil) {
            // simulazione registrazione
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.5) {
                self.user = self.email
                completion?(true)
            }
        }

}


