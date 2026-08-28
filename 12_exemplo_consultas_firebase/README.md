# Consultas no Firestore

# Consultas no Firestore

Exemplo de consultas a uma coleção de cidades no Cloud Firestore.

## Consultas demonstradas

- leitura de todos os documentos;
- filtro por país;
- ordenação com limite de resultados;
- `arrayContains` combinado com outro filtro.

## Pré-requisitos

Configure um projeto Firebase, os aplicativos Flutter e as regras do Firestore.
Crie os documentos esperados pelas telas de cadastro e consulta. Algumas
combinações de filtros podem exigir um índice composto; o próprio Firebase
indica o índice necessário no erro da consulta.

## Executar

```bash
flutter pub get
flutter run
```

Leia `lib/consulta_cidades.dart` acompanhando cada `where`, `orderBy` e
`limit`.

## Exercício

Crie uma consulta por população e compare os resultados com a consulta
ordenada por nome.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
