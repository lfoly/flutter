# CRUD em memória

Agenda de contatos armazenada apenas na memória enquanto o aplicativo está
aberto.

## Conceitos

- modelo simples em `Contato`;
- inclusão, edição, listagem e exclusão;
- atualização da interface após uma operação;
- diferença entre dados da tela e dados do controlador.

## Executar

```bash
flutter pub get
flutter run
```

Leia `lib/contato_controller.dart` antes das telas para acompanhar o ciclo do
CRUD.

## Exercício

Feche e abra o aplicativo novamente. Observe por que os contatos desaparecem.
Depois, adicione uma confirmação antes da exclusão.
