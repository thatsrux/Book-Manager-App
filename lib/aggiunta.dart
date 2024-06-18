import 'package:flutter/material.dart';
import 'libro.dart';
import 'database_helper.dart';

class Aggiunta extends StatefulWidget {
  const Aggiunta({super.key});

  @override
  State<Aggiunta> createState() => _AggiuntaState();
}

class _AggiuntaState extends State<Aggiunta> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _autoreController = TextEditingController();
  final TextEditingController _pagineController = TextEditingController();
  final TextEditingController _pagine_letteController = TextEditingController();

  Future<void> _addLibro() async {
    final nome = _nomeController.text;
    final autore = _autoreController.text;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagine_letteController.text);

    final libro =
        Libro(nome: nome, autore: autore, pagine: pagine, pagine_lette: pagineLette);
    await DatabaseHelper.instance.insertLibro(libro);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Libri'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nomeController,
            decoration: const InputDecoration(labelText: 'Nome'),
          ),
          TextField(
            controller: _autoreController,
            decoration: const InputDecoration(labelText: 'Autore'),
          ),
          TextField(
            controller: _pagineController,
            decoration: const InputDecoration(labelText: 'Pagine'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _pagine_letteController,
            decoration: const InputDecoration(labelText: 'Pagine Lette'),
          ),
          ElevatedButton(
            onPressed: _addLibro,
            child: const Text('Aggiungi un Libro'),
          ),
        ],
      ),
    );
}
}