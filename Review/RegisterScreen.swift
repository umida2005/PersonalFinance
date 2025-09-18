//
//  RegisterScreen.swift
//  Review
//
//  Created by mac on 17/09/25.
//
import SwiftUI

struct RegisterScreen : View {
    @State var username : String = ""
    @State var password : String = ""
    @State var confirmPassword : String = ""
    var body : some View {
        VStack{
            TextField("Enter username", text: $username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(height: 50)
            TextField("Enter password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(height: 50)
            TextField("Confirm password", text: $confirmPassword)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(height: 50)
            
            Button(action:{}){
                Text("Register")
                    .foregroundColor(Color.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
            
        }.padding(.horizontal,24)
    }
    
}
#Preview {
    RegisterScreen()
}
