# 📱 Gerenciador de Usuários - Frontend Flutter

Este é o projeto de Frontend desenvolvido em Flutter para a disciplina de Dispositivos Móveis (UTFPR-CM). O aplicativo consome uma API Node.js para realizar o gerenciamento completo de usuários.

## 🚀 Funcionalidades

- **Listagem**: Visualização de usuários cadastrados no banco de dados.
- **Cadastro**: Adição de novos usuários (Nome e E-mail).
- **Edição**: Atualização de dados de usuários existentes.
- **Exclusão**: Remoção de usuários com confirmação.

## 🛠️ Tecnologias

- **Flutter & Dart**: Framework e linguagem para o desenvolvimento UI.
- **HTTP Package**: Para comunicação assíncrona com o Backend.
- **Material Design**: Interface moderna e responsiva.

## ⚙️ Como Executar

### Pré-requisitos

- [Flutter SDK](https://docs.flutter.dev/get-started/install/windows) configurado (Versão >= 3.3.0).
- **Backend** em execução (na porta 3000).

### Passo a Passo

1.  **Obter as dependências**:
    ```bash
    flutter pub get
    ```
2.  **Configurar a URL da API**:
    No arquivo `lib/main.dart`, verifique a variável `apiUrl`:
    - Para **Web/Desktop**: `http://localhost:3000/usuarios`
    - Para **Emulador Android**: `http://10.0.2.2:3000/usuarios`

3.  **Executar o App**:
    ```bash
    flutter run -d chrome
    ```

---

Desenvolvido por **Daniel** - Bacharelado em Ciência da Computação - UTFPR 🎓
