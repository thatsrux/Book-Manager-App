import 'package:flutter/material.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class AggiuntaCategorie extends StatefulWidget {
  const AggiuntaCategorie({super.key, this.libroToEdit});

  // Libro da modificare: può essere passato come parametro opzionale.
  final Libro? libroToEdit;

  @override
  State<AggiuntaCategorie> createState() => _AggiuntaCategorieState();
}

class _AggiuntaCategorieState extends State<AggiuntaCategorie> {
  final TextEditingController _categorieController = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aggiungi categoria'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _categorieController,
            decoration: const InputDecoration(labelText: 'Nuova Categoria:'),
          ),
          /*ElevatedButton(
            onPressed: _addLibro,
            child: const Text('Aggiungi Categoria'),
          ),
          */
        ],
      ),
    );
}
}