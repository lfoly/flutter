import 'package:flutter/material.dart';
import 'contato.dart';
import 'database.dart';

class Formulario extends StatefulWidget {
  const Formulario({super.key, this.contatoSelecionado});

  final Map? contatoSelecionado;

  @override
  State<Formulario> createState() => _FormularioState();
}

class _FormularioState extends State<Formulario> {
  final Database db = Database();
  TextEditingController nomeCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController telefoneCtrl = TextEditingController();

  String? id;

  @override
  void initState() {
    super.initState();
    if (widget.contatoSelecionado != null) {
      id = widget.contatoSelecionado!['id'];
      nomeCtrl.text = widget.contatoSelecionado!['nome'];
      emailCtrl.text = widget.contatoSelecionado!['email'];
      telefoneCtrl.text = widget.contatoSelecionado!['telefone'];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(id == null ? "Novo Contato" : "Editar Contato"),
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextField(
              controller: nomeCtrl,
              decoration: const InputDecoration(labelText: "Nome"),
            ),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: telefoneCtrl,
              decoration: const InputDecoration(labelText: "Telefone"),
            ),
            ElevatedButton(
              onPressed: () async {
                Contato c = Contato(
                  nome: nomeCtrl.text,
                  email: emailCtrl.text,
                  telefone: telefoneCtrl.text,
                );

                if (id == null) {
                  await db.incluir(c);
                } else {
                  await db.editar(id!, c);
                }

                if (context.mounted) {
                  Navigator.pop(context);
                }
              },
              child: Text("Gravar"),
            ),
          ],
        ),
      ),
    );
  }
}
