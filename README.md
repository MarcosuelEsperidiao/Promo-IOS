# Promo-App

Aplicativo iOS para compartilhamento e descoberta de promoções locais. Desenvolvido em **SwiftUI** seguindo a arquitetura **MVVM**.

## Screenshots

| Login | Feed | Adicionar Produto |
|-------|------|-------------------|
| ![Login](screenshots/login.png) | ![Feed](screenshots/feed.png) | ![Add](screenshots/add.png) |

## Funcionalidades

- **Autenticação**: Login e cadastro de usuários
- **Feed de Promoções**: Visualização de produtos com pull-to-refresh
- **Cadastro de Produtos**: Adicione promoções com foto, preço e localização
- **Perfil**: Gerenciamento de conta e foto de perfil

## Arquitetura

O projeto segue o padrão **MVVM (Model-View-ViewModel)** com as seguintes camadas:

```
Promo-IOS/
├── Core/
│   ├── Constants.swift       # Configurações da API, cores e layout
│   └── NetworkError.swift    # Tratamento de erros de rede
├── Models/
│   ├── User.swift
│   ├── Product.swift
│   ├── LoginRequest.swift
│   ├── LoginResponse.swift
│   └── CreateUser.swift
├── ViewModels/
│   ├── LoginViewModel.swift
│   ├── CreateUserViewModel.swift
│   ├── AddProductViewModel.swift
│   ├── LayoutUserViewModel.swift
│   └── PerfilUserViewModel.swift
├── Views/
│   ├── RootView.swift        # Gerenciamento de navegação
│   ├── Login.swift
│   ├── CreateUserView.swift
│   ├── LayoutUserView.swift
│   ├── AddProductView.swift
│   ├── PerfilUserView.swift
│   └── ProductRow.swift
├── Services/
│   ├── AuthService.swift
│   ├── CreateUserService.swift
│   └── AddProductService.swift
└── Extensions/
    ├── Color.swift
    └── String+PhoneFormatter.swift
```

## Tecnologias

- **SwiftUI** - Framework de UI declarativa
- **Combine** - Programação reativa
- **URLSession** - Networking nativo
- **MVVM** - Arquitetura
- **Protocol-Oriented Programming** - Services com protocolos para testabilidade

## Requisitos

- iOS 16.0+
- Xcode 15.0+
- Swift 5.9+

## Instalação

1. Clone o repositório:
```bash
git clone https://github.com/seu-usuario/Promo-IOS.git
```

2. Abra o projeto no Xcode:
```bash
cd Promo-IOS
open Promo-IOS.xcodeproj
```

3. Configure a URL da API em `Core/Constants.swift`:
```swift
enum API {
    static let baseURL = "https://sua-api.com"
}
```

4. Build e execute o projeto (Cmd + R)

## Estrutura de Código

### Services (Camada de Rede)

Os services utilizam protocolos para permitir injeção de dependência e facilitar testes:

```swift
protocol AuthServiceProtocol {
    func login(phone: String, password: String, completion: @escaping (Result<LoginResponse, NetworkError>) -> Void)
}

final class AuthService: AuthServiceProtocol {
    // Implementação
}
```

### ViewModels

ViewModels gerenciam o estado da UI e a lógica de negócio:

```swift
final class LoginViewModel: ObservableObject {
    @Published var phone = ""
    @Published var password = ""
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let authService: AuthServiceProtocol

    init(authService: AuthServiceProtocol = AuthService()) {
        self.authService = authService
    }
}
```

### Constantes Centralizadas

Cores, URLs e valores de layout são centralizados:

```swift
extension Color {
    static let appPrimary = Color(hex: "#257E45")
}

enum Layout {
    static let defaultPadding: CGFloat = 20
    static let buttonHeight: CGFloat = 48
}
```

## Boas Práticas Implementadas

- **Dependency Injection**: Services injetados via inicializador
- **Protocolos**: Abstração de services para testabilidade
- **Estados de Loading**: Feedback visual durante requisições
- **Tratamento de Erros**: `NetworkError` com mensagens localizadas
- **Constantes Centralizadas**: Fácil manutenção e consistência
- **Weak Self**: Prevenção de memory leaks em closures
- **@MainActor**: Thread safety em ViewModels

## Próximos Passos

- [ ] Adicionar testes unitários
- [ ] Implementar cache de imagens
- [ ] Adicionar localização (i18n)
- [ ] Implementar busca de produtos
- [ ] Adicionar notificações push

## Autor

**Marcosuel Silva**

- GitHub: [@seu-usuario](https://github.com/seu-usuario)
- LinkedIn: [seu-linkedin](https://linkedin.com/in/seu-linkedin)

## Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.
