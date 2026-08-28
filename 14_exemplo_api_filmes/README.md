# Filmes com API REST

# Filmes com API REST

Aplicativo que consulta os próximos lançamentos da API do The Movie Database
(TMDb) e exibe os pôsteres em uma grade.

## Conceitos

- requisição HTTP com `http`;
- conversão de JSON para o modelo `Filme`;
- carregamento de imagens de rede com cache;
- construção de uma grade com `GridView`.

## Pré-requisitos

Crie uma conta no TMDb e obtenha uma chave de API. A chave usada durante a aula
deve ser fornecida por configuração local e não publicada no Git. O exemplo
também depende de internet e pode apresentar uma lista vazia ou erro quando a
API estiver indisponível.

## Executar

```bash
flutter pub get
flutter run
```

Comece em `lib/tela_principal.dart` e acompanhe a conversão em `lib/filme.dart`.

## Exercício

Implemente estados de carregamento e erro e permita atualizar a lista com
`RefreshIndicator`.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
