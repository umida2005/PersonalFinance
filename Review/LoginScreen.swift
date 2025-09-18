//
//  ContentView.swift
//  Review
//
//  Created by mac on 17/09/25.
//

import SwiftUI

struct LoginScreen: View {
    @State private var name: String = ""
    @State private var password: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Finance app")
                .foregroundColor(.blue)
                .font(.title)

            TextField("Enter your userName", text: $name)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(height: 50)

            SecureField("Enter your password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .frame(height: 50)

            Button(action: {
            }) {
                Text("Login")
                    .foregroundColor(.white)
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(Color.blue)
                    .cornerRadius(8)
            }
        }
        .padding(.horizontal, 24)
    }
}


#Preview {
    LoginScreen()
}
