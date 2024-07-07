import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Services/notifications_service.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';
import 'package:image_picker/image_picker.dart';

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

  File? _selectedImage;

  @override
  void initState() {
    super.initState();

    // se il libro da modificare è passato come parametro inizializza i campi di testo con i valori del libro.
    widget.libroToEdit != null
        ? {
            _selectedImage = widget.libroToEdit!.copertina.toString() != ""
                ? File(widget.libroToEdit!.copertina!)
                : null,
            _titoloController.text = widget.libroToEdit!.titolo,
            _autoreController.text = widget.libroToEdit!.autore,
            _pagineController.text = widget.libroToEdit!.pagine.toString(),
            _pagineLetteController.text =
                widget.libroToEdit!.pagineLette.toString(),
            _genereController.text = (widget.libroToEdit!.genere)!,
            _paroleChiaveController.text = (widget.libroToEdit!.paroleChiave)!,
          }
        : null;
  }

  Future _pickImage() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (returnedImage == null) return;

    setState(() {
      _selectedImage = File(returnedImage!.path);
    });
  }

  Future _deleteImage() async {
    setState(() {
      _selectedImage = null;
    });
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
    final copertina = _selectedImage?.path;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagineLetteController.text);
    final genere = _genereController.text;
    final paroleChiave = _paroleChiaveController.text;
    final ultimaModifica = DateTime.now();
    final dataAggiunta = DateTime.now();

    final libro = Libro(
        titolo: titolo,
        autore: autore,
        copertina: copertina,
        pagine: pagine,
        pagineLette: pagineLette,
        genere: genere,
        paroleChiave: paroleChiave,
        ultimaModifica: ultimaModifica,
        dataAggiunta: dataAggiunta);
    await DatabaseHelper.instance.insertLibro(libro);
    Navigator.pop(context);
  }

  Future<void> _updateLibro() async {
    // se il libro da modificare è passato come parametro, allora aggiorna il libro.
    final id = widget.libroToEdit!.id;
    final titolo = _titoloController.text;
    final autore = _autoreController.text;
    final copertina = _selectedImage?.path;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagineLetteController.text);
    final genere = _genereController.text;
    final paroleChiave = _paroleChiaveController.text;

    final libro = Libro(
        id: id,
        titolo: titolo,
        autore: autore,
        copertina: copertina,
        pagine: pagine,
        pagineLette: pagineLette,
        genere: genere,
        paroleChiave: paroleChiave,
        ultimaModifica: pagineLette != widget.libroToEdit!.pagineLette
            ? DateTime.now()
            : widget.libroToEdit!.ultimaModifica,
        dataAggiunta: widget.libroToEdit!.dataAggiunta);


    NotificationService().cancelAll();

    pagineLette != widget.libroToEdit!.pagineLette
        ? {
            NotificationService().cancelAll(),
            NotificationService().scheduleNotification(
                title: 'Ricorda di leggere ${widget.libroToEdit!.titolo}!',
                body:
                    'È un po\' che non leggi questo libro, che ne dici di rimediare?',
                scheduledNotificationDateTime:
                    DateTime.now().add(const Duration(seconds: 10)))
          }
        : null;

    await DatabaseHelper.instance.updateLibro(libro);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aggiungi o modifica libro'),
      ),
      body: ListView(
        children: [
          _selectedImage != null
              ? Center(
                  child: Image.file(
                    _selectedImage!,
                    width: 150,
                    height: 190,
                    fit: BoxFit.fill,
                  ),
                )
              : const Text('Nessuna immagine di copertina selezionata'),
          ElevatedButton(
            onPressed: () => _pickImage(),
            child: _selectedImage != null
                ? const Text('Modifica Immagine')
                : const Text('Aggiungi Immagine'),
          ),
          if (_selectedImage != null)
            ElevatedButton(
              onPressed: () => _deleteImage(),
              child: const Text('Elimina Immagine'),
            ),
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
            onChanged: (value) {
              if (int.parse(value) > int.parse(_pagineController.text)) {
                _pagineLetteController.text = _pagineController.text;
              }
            },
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
        ],
      ),
    );
  }
}
