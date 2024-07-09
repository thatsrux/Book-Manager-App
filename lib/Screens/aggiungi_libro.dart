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
  final TextEditingController _descrizioneController = TextEditingController();

  File? _selectedImage;

  @override
  void initState() {
    super.initState();

    // Se il libro da modificare è passato come parametro inizializza i campi di testo con i valori del libro.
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
            _descrizioneController.text =
                widget.libroToEdit!.descrizione.toString(),
          }
        : null;
  }

  Future _pickImage() async {
    final returnedImage =
        await ImagePicker().pickImage(source: ImageSource.gallery);

    if (returnedImage == null) return;

    setState(() {
      _selectedImage = File(returnedImage.path);
    });
  }

  Future _deleteImage() async {
    setState(() {
      _selectedImage = null;
    });
  }

  Future<void> _addLibro() async {
    // Se il libro da modificare è passato come parametro, allora rimanda alla funzione per aggiornare il libro.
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
    final descrizione = _descrizioneController.text;
    final ultimaModifica = DateTime.now();
    final dataAggiunta = DateTime.now();

    final libro = Libro(
        titolo: titolo,
        autore: autore,
        copertina: copertina,
        pagine: pagine,
        pagineLette: pagineLette <= pagine ? pagineLette : pagine,
        genere: genere,
        descrizione: descrizione,
        paroleChiave: paroleChiave,
        ultimaModifica: ultimaModifica,
        dataAggiunta: dataAggiunta);
    await DatabaseHelper.instance.insertLibro(libro);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _updateLibro() async {
    // Se il libro da modificare è passato come parametro, allora aggiorna il libro.
    final id = widget.libroToEdit!.id;
    final titolo = _titoloController.text;
    final autore = _autoreController.text;
    final copertina = _selectedImage?.path;
    final pagine = int.parse(_pagineController.text);
    final pagineLette = int.parse(_pagineLetteController.text);
    final genere = _genereController.text;
    final recensione = widget.libroToEdit!.recensione;
    final descrizione = _descrizioneController.text;
    final paroleChiave = _paroleChiaveController.text;

    final libro = Libro(
        id: id,
        titolo: titolo,
        autore: autore,
        copertina: copertina,
        pagine: pagine,
        pagineLette: pagineLette <= pagine ? pagineLette : pagine,
        genere: genere,
        recensione: recensione,
        descrizione: descrizione,
        paroleChiave: paroleChiave,
        ultimaModifica: pagineLette != widget.libroToEdit!.pagineLette
            // Se lo stato di lettura viene aggiornato, viene aggiornata anche la data di ultima modifica
            ? DateTime.now()
            : widget.libroToEdit!.ultimaModifica,
        dataAggiunta: widget.libroToEdit!.dataAggiunta);

    pagineLette != widget.libroToEdit!.pagineLette &&
            pagineLette != widget.libroToEdit!.pagine
        // Se lo stato di lettura viene aggiornato, viene programmata una notifica
        ? {
            // Cancella tutte le notifiche attive e ne programma una nuova tra una settimana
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
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aggiungi o modifica libro'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 30, right: 30),
        children: [
          const SizedBox(height: 15),
          GestureDetector(
              onTap: () => _pickImage(),
              child: _selectedImage != null
                  ? Center(
                      child: Image.file(
                        _selectedImage!,
                        width: 150,
                        height: 190,
                        fit: BoxFit.fill,
                      ),
                    )
                  : Center(
                      child: Image.asset(
                      'assets/addImage.png',
                      width: 150,
                      height: 190,
                      fit: BoxFit.fill,
                    ))),
          if (_selectedImage != null)
            Column(children: [
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: () => _deleteImage(),
                child: const Text('Elimina Immagine',
                    style: TextStyle(fontSize: 20)),
              ),
            ]),
          const SizedBox(height: 15),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _titoloController,
            decoration: const InputDecoration(
                labelText: 'Titolo', labelStyle: TextStyle(fontSize: 20)),
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _autoreController,
            decoration: const InputDecoration(
                labelText: 'Autore', labelStyle: TextStyle(fontSize: 20)),
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _pagineController,
            decoration: const InputDecoration(
                labelText: 'Pagine', labelStyle: TextStyle(fontSize: 20)),
            keyboardType: TextInputType.number,
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _pagineLetteController,
            decoration: const InputDecoration(
                labelText: 'Pagine lette', labelStyle: TextStyle(fontSize: 20)),
            keyboardType: TextInputType.number,
            onChanged: (value) {
              // Se il numero di pagine lette è maggiore del numero di pagine totali, viene aggiornato il numero di pagine lette con il numero di pagine totali
              if (int.parse(value) > int.parse(_pagineController.text)) {
                _pagineLetteController.text = _pagineController.text;
              }
            },
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _genereController,
            decoration: const InputDecoration(
                labelText: 'Genere (separare con una virgola)', labelStyle: TextStyle(fontSize: 20)),
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _descrizioneController,
            decoration: const InputDecoration(
                labelText: 'Descrizione', labelStyle: TextStyle(fontSize: 20)),
          ),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _paroleChiaveController,
            decoration: const InputDecoration(
                labelText: 'Parole chiave (separare con una virgola)',
                labelStyle: TextStyle(fontSize: 20)),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _addLibro,
            child: const Text('Conferma', style: TextStyle(fontSize: 20)),
          ),
          ElevatedButton(
            onPressed: () {
              DatabaseHelper.instance.resetDB();
            },
            child: const Text('Reset', style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
    );
  }
}
