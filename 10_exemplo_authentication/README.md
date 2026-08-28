# Autenticação com Firebase

Exemplo de login e cadastro com Firebase Authentication em Flutter.

## Conceitos

- configuração do Firebase em um projeto Flutter;
- autenticação por email e senha;
- uso de `Form` e validação de campos;
- navegação entre telas após login e cadastro;
- tratamento de mensagens de erro do Firebase.

## Pré-requisitos

1. Crie um projeto no Firebase.
2. Ative o serviço de Authentication.
3. Habilite o método de login por email e senha.
4. Gere o arquivo `lib/firebase_options.dart` com o FlutterFire.
5. Verifique as configurações do app em Android/iOS/web antes de testar.

## Executar

```bash
flutter pub get
flutter run
```

## Estrutura

- `lib/main.dart`: inicialização do app e tema;
- `lib/login.dart`: tela de login;
- `lib/signup.dart`: tela de cadastro;
- `lib/home.dart`: área após autenticação;
- `lib/authentication.dart`: helper com `signIn`, `signUp` e `signOut`.

## Exercício

Adicione uma tela de recuperação de senha e mostre indicador de carregamento enquanto a autenticação está em andamento.
