import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:exemplo_authentication/authentication.dart';
import 'package:exemplo_authentication/login.dart';
import 'package:exemplo_authentication/signup.dart';

void main() {
  testWidgets('exibe o formulário de login e navega para cadastro', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Login()));

    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Senha'), findsOneWidget);
    expect(find.text('Registre-se'), findsOneWidget);

    await tester.tap(find.text('Registre-se'));
    await tester.pumpAndSettle();

    expect(find.byType(Signup), findsOneWidget);
  });

  test('traduza mensagens de erro do Firebase', () {
    expect(
      AuthenticationHelper.traduzirRetorno('The email address is badly formatted.'),
      'Formato inválido de email',
    );
    expect(
      AuthenticationHelper.traduzirRetorno('Password should be at least 6 characters'),
      'A senha deve possuir ao menos 6 caracteres',
    );
    expect(
      AuthenticationHelper.traduzirRetorno(
        'The email address is already in use by another account.',
      ),
      'O email digitado já está em uso por outra conta',
    );
    expect(
      AuthenticationHelper.traduzirRetorno(
        'There is no user record corresponding to this identifier. The user may have been deleted.',
      ),
      'Usuário não encontrado.',
    );
  });
}
