//
//  PerfilUserView.swift
//  Promo-IOS
//
//  Created by Marcosuel Silva on 23/08/25.
//

import SwiftUI

struct PerfilUserView: View {
    @StateObject private var viewModel = PerfilUserViewModel()

    var body: some View {
        VStack(spacing: Layout.defaultPadding) {
            if let image = viewModel.decodeProfileImage() {
                Image(uiImage: image)
                    .resizable()
                    .scaledToFill()
                    .frame(width: Layout.profileImageSize, height: Layout.profileImageSize)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.gray.opacity(0.5), lineWidth: 1))
                    .padding(.top, 40)
            } else {
                Image(systemName: "person.circle.fill")
                    .resizable()
                    .frame(width: Layout.profileImageSize, height: Layout.profileImageSize)
                    .foregroundColor(.gray)
                    .padding(.top, 40)
            }

            Text("Olá, \(viewModel.userName)")
                .font(.system(size: 20, weight: .medium))

            Divider()
                .background(Color.appPrimary.opacity(0.6))
                .padding(.horizontal, Layout.cornerRadius)

            ProfileMenuButton(icon: "person.fill", title: "Informações Pessoais") {}

            ProfileMenuButton(icon: "gear", title: "Configurações") {}

            ProfileMenuButton(icon: "doc.text", title: "Termos e Condições") {
                viewModel.showingTermsAlert = true
            }
            .alert(isPresented: $viewModel.showingTermsAlert) {
                Alert(
                    title: Text("Termos e Condições"),
                    message: Text("Aqui vão os termos e condições do app."),
                    dismissButton: .default(Text("Fechar"))
                )
            }

            Divider()
                .background(Color.appPrimary.opacity(0.6))
                .padding(.horizontal, Layout.cornerRadius)

            Button(action: { viewModel.showingLogoutAlert = true }) {
                HStack {
                    Image(systemName: "rectangle.portrait.and.arrow.right")
                        .frame(width: 25, height: 30)
                    Text("Sair")
                        .foregroundColor(.red)
                    Spacer()
                    Image(systemName: "chevron.right")
                }
                .padding(.horizontal)
            }
            .alert(isPresented: $viewModel.showingLogoutAlert) {
                Alert(
                    title: Text("Sair"),
                    message: Text("Você realmente deseja sair?"),
                    primaryButton: .destructive(Text("Sim"), action: {
                        viewModel.performLogout()
                    }),
                    secondaryButton: .cancel(Text("Cancelar"))
                )
            }

            Spacer()
        }
    }
}

struct ProfileMenuButton: View {
    let icon: String
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack {
                Image(systemName: icon)
                    .frame(width: 25, height: 30)
                Text(title)
                Spacer()
                Image(systemName: "chevron.right")
            }
            .padding(.horizontal)
        }
    }
}

#Preview {
    PerfilUserView()
}
