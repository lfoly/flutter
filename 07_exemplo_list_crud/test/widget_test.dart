import 'package:flutter_test/flutter_test.dart';
import 'package:exemplo_list_crud/contato.dart';
import 'package:exemplo_list_crud/contato_controller.dart';

void main() {
  setUp(() {
    ContatoController.lista.clear();
  });

  test('inclui, edita e exclui um contato', () {
    final contato = Contato(nome: 'Ana', email: 'ana@email.com');
    ContatoController.incluir(contato);
    expect(ContatoController.listar(), contains(contato));

    final atualizado = Contato(nome: 'Ana Silva', email: 'ana@novo.com');
    ContatoController.editar(0, atualizado);
    expect(ContatoController.listar().single.nome, 'Ana Silva');

    ContatoController.excluir(atualizado);
    expect(ContatoController.listar(), isEmpty);
  });
}
