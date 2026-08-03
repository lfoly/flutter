import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'listagem_cidades.dart';

class ConsultaCidades extends StatelessWidget {
  ConsultaCidades({super.key});

  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  final TextEditingController _paisController = TextEditingController();
  final TextEditingController _bairroController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Exemplos de Consultas")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ElevatedButton(
              onPressed: () => obterTodas(context),
              child: const Text("Obter todas as Cidades"),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _paisController,
                    decoration: const InputDecoration(labelText: "País"),
                  ),
                ),
                ElevatedButton(
                  onPressed: () =>
                      filtrarPorPais(context, _paisController.text),
                  child: const Text('Filtrar por país'),
                ),
              ],
            ),
            ElevatedButton(
              onPressed: () => ordenarElimitar(context),
              child: const Text('Obter as 3 cidades mais populosas'),
            ),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _bairroController,
                    decoration: const InputDecoration(labelText: "Bairro"),
                  ),
                ),
                ElevatedButton(
                  onPressed: () =>
                      filtrarPorBairroEcapital(context, _bairroController.text),
                  child: const Text('Filtrar por bairro e se é capital'),
                ),
              ],
            ),
            /*ElevatedButton(
              onPressed: () => filtrarPets(context),
              child: const Text('Obter os pets'),
            ),*/
          ],
        ),
      ),
    );
  }

  // Navega para a tela de listagem de cidades
  void listarCidades(
    BuildContext context,
    List<Map<String, dynamic>> cidades,
  ) async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ListagemCidades(cidades: cidades),
      ),
    );
  }

  // Método para obter todas as cidades
  Future obterTodas(BuildContext context) async {
    var snapshot = await firestore.collection('cidades').get();
    List<Map<String, dynamic>> cidades = snapshot.docs
        .map((doc) => {"id": doc.id, ...doc.data()})
        .toList();
    listarCidades(context, cidades);
  }

  // Método para filtrar cidades por país
  void filtrarPorPais(BuildContext context, String pais) async {
    var snapshot = await firestore
        .collection('cidades')
        .where('pais', isEqualTo: pais)
        .get();
    List<Map<String, dynamic>> cidades = snapshot.docs
        .map((doc) => {"id": doc.id, ...doc.data()})
        .toList();
    listarCidades(context, cidades);
  }

  // Método para ordenar cidades por população e limitar os resultados
  void ordenarElimitar(BuildContext context) async {
    var snapshot = await firestore
        .collection('cidades')
        .orderBy('populacao', descending: true)
        .limit(3)
        .get();
    List<Map<String, dynamic>> cidades = snapshot.docs
        .map((doc) => {"id": doc.id, ...doc.data()})
        .toList();
    listarCidades(context, cidades);
  }

  // Método para combinar filtros (array e capital)
  void filtrarPorBairroEcapital(BuildContext context, String bairro) async {
    var snapshot = await firestore
        .collection('cidades')
        .where('bairros', arrayContains: bairro)
        .where('capital', isEqualTo: true)
        .get();
    List<Map<String, dynamic>> cidades = snapshot.docs
        .map((doc) => {"id": doc.id, ...doc.data()})
        .toList();
    listarCidades(context, cidades);
  }

  // Método para filtrar subcoleções - Usei de exemplo em outra aula
  /*void filtrarPets(BuildContext context) async {
    var snapshot = await firestore
        .collection('contatos')
        .doc("CAbVqe1glw4PCBDxn98t")
        .collection("pets")
        .get();
    List<Map<String, dynamic>> cidades = snapshot.docs
        .map((doc) => {"id": doc.id, ...doc.data()})
        .toList();
    listarCidades(context, cidades);
  }*/
}
