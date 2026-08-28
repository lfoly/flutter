import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:exemplo_shared_pref_login/cadastro.dart';
import 'package:exemplo_shared_pref_login/home.dart';
import 'package:exemplo_shared_pref_login/principal.dart';

void main() {
  testWidgets('encaminha primeiro acesso para cadastro', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const MaterialApp(home: Home()));
    await tester.pumpAndSettle();

    expect(find.byType(Cadastro), findsOneWidget);
  });

  testWidgets('encaminha usuário salvo para a tela principal', (tester) async {
    SharedPreferences.setMockInitialValues({'usuario': 'Carla'});
    await tester.pumpWidget(const MaterialApp(home: Home()));
    await tester.pumpAndSettle();

    expect(find.byType(Principal), findsOneWidget);
    expect(find.text('Bem-vindo, Carla!'), findsOneWidget);
  });
}
