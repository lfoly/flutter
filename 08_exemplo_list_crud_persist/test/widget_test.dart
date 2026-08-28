import 'package:flutter_test/flutter_test.dart';
import '../lib/contato.dart';

void main() {
  test('converte contato para JSON e recupera seus dados', () {
    final original = Contato(
      nome: 'Bruno',
      email: 'bruno@email.com',
      telefone: '99999-0000',
    );

    final recuperado = Contato.fromJson(original.toJson());

    expect(recuperado.nome, original.nome);
    expect(recuperado.email, original.email);
    expect(recuperado.telefone, original.telefone);
  });
}
