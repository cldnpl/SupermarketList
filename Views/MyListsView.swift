//
//  SwiftUIView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 05/11/25.
//

import SwiftUI

struct MyListsView: View {
    @ObservedObject var authVM: AuthViewModel  // ← aggiungi questo
    @State private var isPressed = false
    @State private var showPopover = false
    @Binding var dismissSheet : Bool
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                
                // Titolo + Bottone in un HStack
                HStack {
                    //MARK: -My List
                    
                    Text("My Lists")
                        .font(.largeTitle)
                        .bold()
                    
                    Spacer() // spinge il bottone a destra
                    
                    // MARK: - sheet
                    Button(action: {
                        isPressed = true
                        showPopover = true
                    }) {
                        Image(systemName: authVM.user == nil ? "person.2" : "person.crop.circle.fill")
                            .foregroundColor(.blue)
                    }
                    .padding()
                    .font(.largeTitle)
                    .sheet(isPresented: $showPopover) {
                        ZStack {
                            Rectangle()
                                .frame(width: 650, height: 400)
                                .foregroundStyle(Color.primary.opacity(0.025))
                                .cornerRadius(20)
                            
                            // mostra la view giusta a seconda dello stato
                            if authVM.user == nil {
                                AuthView(authVM: authVM, dismissSheet: $showPopover)
                                    .frame(maxWidth: 400)
                            } else {
                                LoggedInView(authVM: authVM)
                                    .frame(maxWidth: 400)
                            }
                        }
                    }

                    //MARK: -plus button
                    
                    NavigationLink(destination: CreateListView()) {
                        Text("+")
                            .padding(.horizontal, -5)
                            .foregroundColor(.white)
                            .font(.largeTitle)
                            .padding(20)
                            .background(Color.blue.opacity(0.9))
                            .clipShape(Circle())
                    }
                }
                .padding(.horizontal)
                .padding(.top)
              
                //MARK: -Benvenuto e clicca +
                VStack(spacing: 10) {
                    Text("Welcome to Buy Me a Pie!")
                        .font(.body)
                        .bold()
                        .multilineTextAlignment(.center)
                    
                    (Text("Touch the icon \"")
                     + Text("+").foregroundColor(.blue)
                     + Text("\" to create your first list"))
                    .font(.body)
                    .multilineTextAlignment(.center)
                }
                .frame(width: 350, height: 700)
                .padding(.horizontal)
            }
        }
    }
}


//MARK: -Preview

#Preview {
    MyListsView(authVM: AuthViewModel(), dismissSheet: .constant(false))
}
