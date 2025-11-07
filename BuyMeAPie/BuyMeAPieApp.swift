import SwiftUI
import Firebase

@main
struct BuyMeAPieApp: App {
    @StateObject private var authVM = AuthViewModel() // ViewModel globale
    @State private var showPopover = false
    

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            MyListsView(authVM: authVM, dismissSheet: $showPopover)
        }
    }
}
