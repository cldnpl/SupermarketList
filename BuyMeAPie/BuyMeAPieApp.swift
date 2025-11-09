import SwiftUI
import Firebase

@main
struct BuyMeAPieApp: App {
    @StateObject private var authVM = AuthViewModel() // ViewModel globale

    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            MyListsView(authVM: authVM, dismissSheet: .constant(false))
        }
    }
}
