//
//  SwiftUIView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 09/11/25.
//

import SwiftUI

struct LoggedInView: View {
    @ObservedObject var authVM: AuthViewModel
    var body: some View {
        ZStack{
            Rectangle()
                .frame(width: 350, height: 200)
                .foregroundStyle(Color.primary.opacity(0.025))
                .cornerRadius(20)
            
            VStack{
                
                HStack{
                    Image(systemName: "person.circle")
                        .foregroundStyle(Color.blue)
                        .font(Font.system(size: 25))
                    
                    // mostra l'email dell'utente loggato
                    if let email = authVM.user {
                        Text(email)
                            .font(.headline.bold())
                            .foregroundColor(.primary)
                    } else {
                        Text("Unknown user")
                            .font(.headline.bold())
                            .foregroundColor(.primary)
                        
                    }
                    
                }
                .padding()
                Button("Logout"){authVM.signOut()}
                    .foregroundStyle(Color.red)
            }
        }
    }
}

#Preview {
    LoggedInView(authVM: AuthViewModel())
}
