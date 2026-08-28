import 'package:flutter/material.dart';
import 'tela_principal.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Exemplo API Filmes',
      theme: ThemeData(colorSchemeSeed: Colors.green),
      home: const TelaPrincipal(),
    );
  }
}
