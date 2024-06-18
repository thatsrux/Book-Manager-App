import 'package:flutter/material.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class Aggiunta extends StatefulWidget {
  const Aggiunta({super.key});

  @override
  State<Aggiunta> createState() => _AggiuntaState();
}

class _AggiuntaState extends State<Aggiunta> {
  final TextEditingController _titoloController = TextEditingController();
  final TextEditingController _autoreController = TextEditingController();
  final TextEditingController _pagineController = TextEditingController();
  final TextEditingController _pagineLetteController = TextEditingController();
  final TextEditingController _genereController = TextEditingController();
  final TextEditingController _paroleChiaveController = TextEditingController();

  Future<void> _addLibro() async {
    final titolo = _titoloController.text;
    final autore = _autoreController.text;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagineLetteController.text);
    final genere = _genereController.text;
    final paroleChiave = _paroleChiaveController.text;

    final libro =
        Libro(titolo: titolo, autore: autore, pagine: pagine, pagineLette: pagineLette, genere: genere, paroleChiave: paroleChiave);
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
            controller: _titoloController,
            decoration: InputDecoration(labelText: 'Titolo'),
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
            controller: _pagineLetteController,
            decoration: InputDecoration(labelText: 'Pagine Lette'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _genereController,
            decoration: InputDecoration(labelText: 'Genere'),
          ),
          TextField(
            controller: _paroleChiaveController,
            decoration: InputDecoration(labelText: 'Parole Chiave'),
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