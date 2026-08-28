# Primeiro CRUD com Firestore

# Primeiro CRUD com Firestore

Exemplo mínimo de cadastro e listagem de pessoas em uma coleção Firestore
chamada `pessoas`.

## Conceitos

- criação de um documento com `collection(...).add(...)`;
- campos de texto e conversão de dados;
- leitura dos documentos cadastrados;
- navegação entre inclusão e listagem.

## Pré-requisitos

Configure um projeto Firebase e gere `lib/firebase_options.dart` com FlutterFire.
Crie a coleção `pessoas` ou deixe o primeiro cadastro criá-la. Revise as regras
do Firestore; regras abertas servem apenas para uma demonstração local e não
devem ser usadas em produção.

## Executar

```bash
flutter pub get
flutter run
```

## Exercício

Adicione validação aos campos e mostre uma mensagem de sucesso ou erro após a
gravação.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
