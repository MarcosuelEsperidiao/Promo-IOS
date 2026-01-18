//
//  CreateUserView.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 22/08/25.
//

import SwiftUI

struct CreateUserView: View {
    @StateObject private var viewModel = CreateUserViewModel()
    @Environment(\.dismiss) var dismiss

    var body: some View {
        ZStack {
            LinearGradient(
                gradient: Gradient(colors: [Color.appPrimary, Color.appSecondary]),
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()

            VStack(spacing: Layout.defaultPadding) {
                Text("Criar Conta")
                    .font(.system(size: 30, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.top, 40)

                TextField("Primeiro Nome", text: $viewModel.name)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal, Layout.defaultPadding)

                TextField("Celular", text: Binding(
                    get: { viewModel.phone },
                    set: { viewModel.phone = viewModel.formatPhoneNumber($0) }
                ))
                .keyboardType(.numberPad)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding(.horizontal, Layout.defaultPadding)

                SecureField("Senha", text: $viewModel.password)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding(.horizontal, Layout.defaultPadding)

                Text("A senha deve ter \(Validation.passwordLength) dígitos")
                    .foregroundColor(.white.opacity(0.8))
                    .font(.caption)

                Button(action: {
                    viewModel.createUser()
                }) {
                    if viewModel.isLoading {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .appPrimary))
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .cornerRadius(Layout.cornerRadius)
                    } else {
                        Text("Criar conta")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.white)
                            .foregroundColor(.appPrimary)
                            .cornerRadius(Layout.cornerRadius)
                    }
                }
                .disabled(viewModel.isLoading)
                .padding(.horizontal, Layout.defaultPadding)

                if let message = viewModel.message, !viewModel.success {
                    Text(message)
                        .foregroundColor(.red)
                        .padding(.top, Layout.cornerRadius)
                }

                Spacer()
            }
        }
        .alert(isPresented: $viewModel.success) {
            Alert(
                title: Text("Sucesso"),
                message: Text("Conta criada com sucesso"),
                dismissButton: .default(Text("OK")) {
                    dismiss()
                }
            )
        }
    }
}

#Preview {
    CreateUserView()
}
