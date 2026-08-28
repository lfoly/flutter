# Agenda com Firebase

# Agenda com Firebase

Aplicação de agenda que demonstra um CRUD de contatos usando Cloud Firestore.

## Conceitos

- inicialização do Firebase;
- inclusão, edição e exclusão de documentos;
- leitura de uma coleção em uma tela Flutter;
- separação entre banco, modelo e interface.

## Pré-requisitos

1. Crie um projeto no Firebase.
2. Configure os aplicativos Flutter com FlutterFire.
3. Confira as regras do Firestore antes de usar o exemplo.

As opções geradas ficam em `lib/firebase_options.dart`. Elas identificam o
aplicativo, mas as regras do banco continuam sendo responsabilidade do projeto.

## Executar

```bash
flutter pub get
flutter run
```

## Exercício

Adicione uma busca por nome e trate separadamente os estados de carregamento,
lista vazia e erro de conexão.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
