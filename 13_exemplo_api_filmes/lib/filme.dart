class Filme {
  final String titulo;
  final String posterUrl;

  Filme({required this.titulo, required this.posterUrl});

  factory Filme.fromJson(Map<String, dynamic> json) {
    return Filme(titulo: json['title'], posterUrl: json['poster_path']);
  }
}
