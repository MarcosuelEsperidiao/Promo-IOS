//
//  Login.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 31/07/25.
//

import SwiftUI

struct Login: View {
    @StateObject private var viewModel = LoginViewModel()
    @State private var showCreateAccount = false

    var body: some View {
        NavigationStack {
            ZStack(alignment: .top) {
                Color.appPrimary.edgesIgnoringSafeArea(.all)

                VStack(spacing: Layout.defaultPadding) {
                    Spacer().frame(height: Layout.defaultPadding)

                    Text("Bem Vindo")
                        .font(.system(size: 30))
                        .foregroundColor(.white)

                    Spacer().frame(height: 50)

                    Text("Promo-App")
                        .font(.custom("Raleway-Medium", size: 40))
                        .bold()
                        .foregroundColor(.white)

                    Spacer().frame(height: 60)

                    TextField("Telefone", text: $viewModel.phone)
                        .onChange(of: viewModel.phone) { newValue in
                            viewModel.phone = newValue.formatPhoneNumber()
                        }
                        .keyboardType(.numberPad)
                        .padding()
                        .frame(height: Layout.buttonHeight)
                        .background(RoundedRectangle(cornerRadius: 8).fill(Color.white))
                        .foregroundColor(.appPrimary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, Layout.defaultPadding)
                        .shadow(radius: 5)

                    SecureField("Senha", text: $viewModel.password)
                        .padding()
                        .frame(height: Layout.buttonHeight)
                        .background(RoundedRectangle(cornerRadius: 8).fill(Color.white))
                        .foregroundColor(.appPrimary)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, Layout.defaultPadding)
                        .shadow(radius: 5)

                    Button(action: {
                        UIImpactFeedbackGenerator(style: .light).impactOccurred()
                        viewModel.login()
                    }) {
                        if viewModel.isLoading {
                            ProgressView()
                                .progressViewStyle(CircularProgressViewStyle(tint: .black))
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.appBackground)
                                .cornerRadius(8)
                        } else {
                            Text("Login")
                                .font(.system(size: 20, weight: .medium))
                                .foregroundColor(.black)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.appBackground)
                                .cornerRadius(8)
                        }
                    }
                    .disabled(viewModel.isLoading)
                    .shadow(radius: 5)
                    .padding(.horizontal, Layout.defaultPadding)
                    .padding(.top, 30)

                    HStack {
                        Text("Ainda não tem conta?")
                            .foregroundColor(.white)
                            .font(.system(size: 18))

                        Button(action: {
                            showCreateAccount = true
                        }) {
                            Text("Cadastre-se!")
                                .foregroundColor(.white)
                                .font(.system(size: 20))
                                .bold()
                                .underline()
                        }
                    }
                    .padding(.top, 15)

                    Spacer()

                    HStack {
                        Image(systemName: "questionmark.circle.fill")
                            .resizable()
                            .frame(width: 24, height: 24)
                            .foregroundColor(.black)
                            .padding(.leading, Layout.defaultPadding)

                        Text("Esqueceu a senha?")
                            .foregroundColor(.white)
                            .font(.system(size: 18))
                            .padding(.leading, Layout.cornerRadius)

                        Spacer()
                    }
                    .frame(height: 40)
                    .padding(.bottom, Layout.defaultPadding)
                }
            }
            .alert(isPresented: Binding<Bool>(
                get: { viewModel.errorMessage != nil },
                set: { _ in viewModel.errorMessage = nil }
            )) {
                Alert(
                    title: Text("Erro"),
                    message: Text(viewModel.errorMessage ?? ""),
                    dismissButton: .default(Text("OK"))
                )
            }
            .navigationDestination(isPresented: $showCreateAccount) {
                CreateUserView()
            }
        }
    }
}

#Preview {
    Login()
}
