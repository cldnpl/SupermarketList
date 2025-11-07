//
//  SwiftUIView.swift
//  BuyMeAPie
//
//  Created by Claudia Napolitano on 05/11/25.
//

import SwiftUI

struct MyListsView: View {
    @State private var isPressed = false
    @State private var showPopover = false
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
                    
                    //MARK: - popover
                    Button(action: {
                        isPressed = true
                        showPopover = true
                    }
                    ) {
                        Image(systemName: "person.2")
                    }
                    .padding()
                    .font(.largeTitle)
                    .popover(isPresented: $showPopover) {
                        AuthView(authVM: AuthViewModel())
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
                
                Spacer()
            }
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
        
        
    //MARK: -Preview
    
    #Preview {
        MyListsView()
    }
    
