# Upload de arquivos com Supabase

# Upload de arquivos com Supabase

Exemplo de seleção, upload, listagem e exclusão de arquivos usando o Supabase
Storage.

## Conceitos

- inicialização do `supabase_flutter`;
- seleção de arquivos com `file_picker`;
- upload para um bucket;
- listagem e remoção de objetos.

## Pré-requisitos

Crie um projeto Supabase e um bucket de Storage. Configure a URL e a chave de
cliente por meio de configuração local; não publique credenciais no repositório.
Defina políticas de leitura, upload e exclusão compatíveis com a atividade.

## Executar

```bash
flutter pub get
flutter run
```

O fluxo principal está em `lib/upload_screen.dart`. A disponibilidade do
exemplo depende da conexão e das políticas do bucket.

## Exercício

Mostre o progresso do upload, impeça arquivos muito grandes e trate falhas de
permissão com uma mensagem na tela.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
