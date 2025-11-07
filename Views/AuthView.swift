import SwiftUI
import FirebaseAuth

struct AuthView: View {
    @ObservedObject var authVM: AuthViewModel // riceve il ViewModel dall’esterno
    @GestureState private var isPressed = false
    @State private var selectedAuth = "Login" // Login o Register
    @Binding var dismissSheet : Bool
    
    var body: some View {
        VStack(spacing: 20) {
            
            // MARK: - Titolo
            VStack {
                if selectedAuth == "Register" {
                    Text("Sign up to share your lists")
                } else {
                    Text("Sign in to share your lists")
                }
            }
            .font(.title.bold())
            .frame(width: 500, height: 100)
            
            // MARK: - Campi email e password
            TextField("Email", text: $authVM.email)
                .textFieldStyle(.roundedBorder)
                .autocapitalization(.none)
                .disableAutocorrection(true)
                .keyboardType(.emailAddress)
                .frame(width: 350, height: 25)
            
            SecureField("Password", text: $authVM.password)
                .textFieldStyle(.roundedBorder)
                .frame(width: 350, height: 25)
            
            // MARK: - Bottone Login/Register
            HStack(spacing: 0) {
                Button(action: { selectedAuth = "Login" }) {
                    Text("Login")
                        .foregroundColor(selectedAuth == "Login" ? .white : .blue)
                        .frame(width: 120, height: 20)
                        .padding()
                        .background(selectedAuth == "Login" ? Color.blue : Color.clear)
                        .cornerRadius(8)
                        .shadow(radius: 0.5)
                }
                
                Button(action: { selectedAuth = "Register" }) {
                    Text("Register")
                        .foregroundColor(selectedAuth == "Register" ? .white : .blue)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(selectedAuth == "Register" ? Color.blue : Color.clear)
                        .cornerRadius(8)
                        .shadow(radius: 0.5)
                }
            }
            .overlay(
                RoundedRectangle(cornerRadius: 8)
                    .stroke(Color.blue, lineWidth: 2)
            )
            .padding(.horizontal)
            
            Button(action: {
                if selectedAuth == "Login" {
                    authVM.signIn { success in
                        if success {
                            DatabaseManager.shared.saveUser(email: authVM.email) { _ in
                                dismissSheet = false // chiude lo sheet
                            }
                        }
                    }
                } else {
                    authVM.register { success in
                        if success {
                            DatabaseManager.shared.saveUser(email: authVM.email) { _ in
                                dismissSheet = false
                            }
                        }
                    }
                }
            }) {
                Text("Done")
                    .frame(width: 200, height: 50)
                    .foregroundColor(isPressed ? .white : .blue)
                    .background(
                        Capsule()
                            .fill(isPressed ? Color.blue : Color.clear)
                    )
                    .overlay(
                        Capsule()
                            .stroke(Color.blue, lineWidth: 2)
                    )
            }
            .simultaneousGesture(
                DragGesture(minimumDistance: 0)
                    .updating($isPressed) { _, state, _ in
                        state = true
                    }
            )
            
        }
        .padding()
    }
}



// MARK: - Preview
#Preview {
    AuthView(authVM: AuthViewModel(), dismissSheet: .constant(false))
}
