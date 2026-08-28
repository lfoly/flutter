# Sessão local com SharedPreferences

Exemplo de primeiro acesso, armazenamento de um nome e encerramento de uma
sessão local.

## Conceitos

- leitura e gravação com `SharedPreferences`;
- navegação condicional após uma operação assíncrona;
- `pushReplacement`;
- remoção de uma preferência no logoff.

Este projeto **não implementa autenticação**. O nome salvo é apenas uma
preferência local e não deve ser tratado como credencial.

## Executar

```bash
flutter pub get
flutter run
```

## Exercício

Adicione uma mensagem de erro para impedir o cadastro de um nome vazio.
