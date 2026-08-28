# CRUD com persistência local

Evolução do exemplo `exemplo_list_crud`: os contatos agora são convertidos para
JSON e salvos localmente com `SharedPreferences`.

## Conceitos

- persistência local simples;
- `toJson` e `fromJson`;
- operações assíncronas com `Future`;
- diferença entre salvar e carregar dados.

## Executar

```bash
flutter pub get
flutter run
```

Compare `lib/contato_controller.dart` deste projeto com o controlador do CRUD
em memória.

## Exercício

Adicione um campo ao contato e atualize o modelo, o JSON e o formulário.
