import 'package:flutter/material.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class Aggiunta extends StatefulWidget {
  const Aggiunta({super.key, this.libroToEdit});

  // Libro da modificare: può essere passato come parametro opzionale.
  final Libro? libroToEdit;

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

  @override
  void initState() {
    super.initState();

    // se il libro da modificare è passato come parametro inizializza i campi di testo con i valori del libro.
    widget.libroToEdit != null ? {
      _titoloController.text = widget.libroToEdit!.titolo,
      _autoreController.text = widget.libroToEdit!.autore,
      _pagineController.text = widget.libroToEdit!.pagine.toString(),
      _pagineLetteController.text = widget.libroToEdit!.pagineLette.toString(),
      _genereController.text = (widget.libroToEdit!.genere)!,
      _paroleChiaveController.text = (widget.libroToEdit!.paroleChiave)!,
    } : null;
  }

  Future<void> _addLibro() async {
    // se il libro da modificare è passato come parametro, allora rimanda alla funzione per aggiornare il libro.
    if (widget.libroToEdit != null) {
     _updateLibro();
     Navigator.pop(context);
     return;
    }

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

  Future<void> _updateLibro() async {
    // se il libro da modificare è passato come parametro, allora aggiorna il libro.
    final id = widget.libroToEdit!.id;
    final titolo = _titoloController.text;
    final autore = _autoreController.text;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagineLetteController.text);
    final genere = _genereController.text;
    final paroleChiave = _paroleChiaveController.text;

    final libro =
        Libro(id: id, titolo: titolo, autore: autore, pagine: pagine, pagineLette: pagineLette, genere: genere, paroleChiave: paroleChiave);
    await DatabaseHelper.instance.updateLibro(libro);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aggiungi o modifica libro'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _titoloController,
            decoration: const InputDecoration(labelText: 'Titolo'),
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
            decoration: const InputDecoration(labelText: 'Pagine Lette'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _genereController,
            decoration: const InputDecoration(labelText: 'Genere'),
          ),
          TextField(
            controller: _paroleChiaveController,
            decoration: const InputDecoration(labelText: 'Parole Chiave'),
          ),
          ElevatedButton(
            onPressed: _addLibro,
            child: const Text('Conferma'),
          ),
          ElevatedButton(
            onPressed: DatabaseHelper.instance.resetDB,
            child: const Text('Reset Database'),
          ),
        ],
      ),
    );
}
}