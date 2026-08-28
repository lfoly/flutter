import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'filme.dart';

class TelaPrincipal extends StatefulWidget {
  const TelaPrincipal({super.key});

  @override
  State<TelaPrincipal> createState() => _TelaPrincipalState();
}

class _TelaPrincipalState extends State<TelaPrincipal> {
  List<Filme> filmes = [];

  Future<void> obterFilmes() async {
    const apiKey = '6730f8a16bb253a80310a24d39db76bc';
    // Substituir pelo seu API Key do TMDb
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/upcoming?api_key=$apiKey',
    );
    final response = await http.get(url);
    final jsonData = json.decode(response.body);

    List<Filme> upcomingMovies = [];
    for (var item in jsonData['results']) {
      upcomingMovies.add(Filme.fromJson(item));
    }

    setState(() {
      filmes = upcomingMovies;
    });
  }

  @override
  void initState() {
    obterFilmes();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Lançamentos')),
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.7,
        ),
        itemCount: filmes.length,
        itemBuilder: (context, index) {
          final movie = filmes[index];
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Expanded(
                  child: CachedNetworkImage(
                    imageUrl:
                        'https://image.tmdb.org/t/p/w500${movie.posterUrl}',
                    placeholder: (context, url) =>
                        const CircularProgressIndicator(),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  ),
                ),
                const SizedBox(height: 8.0),
                Text(
                  movie.titulo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
