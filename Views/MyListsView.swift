import SwiftUI

struct MyListsView: View {
    @ObservedObject var authVM: AuthViewModel
    @State private var isPressed = false
    @State private var showPopover = false
    @Binding var dismissSheet : Bool
    @State private var shoppingLists: [ShoppingList] = []   // lista globale
    @State private var showMyListView: Bool = false
   
    
    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 20) {
                
                // Titolo + Bottone in un HStack
                HStack {
                    Text("My Lists")
                        .font(.largeTitle)
                        .bold()
                    
                    Spacer()
                    
                    // Profilo
                    Button(action: {
                        isPressed = true
                        showPopover = true
                    }) {
                        Image(systemName: authVM.user == nil ? "person.2" : "person.crop.circle.fill")
                            .foregroundColor(.blue)
                            .font(.largeTitle)
                            
                         
                    }
                    .padding()
                    .font(.largeTitle)
                    .sheet(isPresented: $showPopover) {
                        if authVM.user == nil {
                            AuthView(authVM: authVM, dismissSheet: $showPopover)
                                .frame(maxWidth: 400)
                        } else {
                            LoggedInView(authVM: authVM)
                                .frame(maxWidth: 400)
                        }
                    }
                    
                    // Plus button per creare nuova lista
                    NavigationLink(destination: CreateListView(
                        shoppingLists: $shoppingLists,
                        showMyListView: $showMyListView,
                        authVM: authVM)) {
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
                
                // Benvenuto
                if shoppingLists.isEmpty {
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
                    .padding(.top, 500)
                    .frame(width: 350, height: 120)
                    .padding(.horizontal)
                }
                
                // MARK: - Lista delle card
                List {
                    ForEach(shoppingLists) { list in
                        NavigationLink(destination: ListDetailView(shoppingList: list)) {
                            HStack {
                                Text(list.name)
                                    .font(.headline)
                                    .foregroundColor(.primary)
                                Spacer()
                            }
                            .padding(.vertical, 8)
                        }
                    }
                            .onDelete(perform: deleteList)
                    }
                        .listStyle(.plain)
                        .padding()
                        .shadow(radius: 0.2)
                    
                }
                
            }
        }
    func deleteList(at offsets: IndexSet) {
        shoppingLists.remove(atOffsets: offsets)
    }
}
// MARK: - Preview
#Preview {
    MyListsView(authVM: AuthViewModel(), dismissSheet: .constant(false))
}
