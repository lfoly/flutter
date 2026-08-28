import 'package:flutter_test/flutter_test.dart';
import '../lib/filme.dart';

void main() {
  test('converte o JSON da TMDb em um filme', () {
    final filme = Filme.fromJson({
      'title': 'Filme de teste',
      'poster_path': '/poster.jpg',
    });

    expect(filme.titulo, 'Filme de teste');
    expect(filme.posterUrl, '/poster.jpg');
  });
}