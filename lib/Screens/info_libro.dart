import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Services/notifications_service.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';
import '../Screens/aggiungi_libro.dart';

class InfoLibro extends StatefulWidget {
  const InfoLibro({super.key, required this.libro});

  final Libro libro;

  @override
  State<InfoLibro> createState() => _InfoLibroState();
}

class _InfoLibroState extends State<InfoLibro> {
  final TextEditingController _pagineLetteController = TextEditingController();
  final TextEditingController _recensioneController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // inizializza i campi di testo con i valori del libro.
    _pagineLetteController.text = widget.libro.pagineLette.toString();
    _recensioneController.text = widget.libro.recensione.toString();
  }

  // funzione per aggiornare le pagine lette e la recensione del libro
  Future<void> _updateLibro() async {
    final pagineLette = int.parse(_pagineLetteController.text);
    final recensione = _recensioneController.text;

    final libro = Libro(
        id: widget.libro.id,
        titolo: widget.libro.titolo,
        autore: widget.libro.autore,
        copertina: widget.libro.copertina,
        pagine: widget.libro.pagine,
        pagineLette: pagineLette,
        genere: widget.libro.genere,
        paroleChiave: widget.libro.paroleChiave,
        recensione: recensione,
        ultimaModifica: pagineLette != widget.libro.pagineLette
            ? DateTime.now()
            : widget.libro.ultimaModifica,
        dataAggiunta: widget.libro.dataAggiunta);

    pagineLette != widget.libro.pagineLette && pagineLette != widget.libro.pagine
        ? {
            NotificationService().cancelAll(),
            NotificationService().scheduleNotification(
                title: 'Ricorda di leggere ${widget.libro.titolo}!',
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
        title: const Text('Informazioni Libro'),
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 30, right: 30),
        children: [
          const SizedBox(height: 15),
          Align(
            alignment: Alignment.center,
            child:
            Container(
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      spreadRadius: 4,
                      blurRadius: 4,
                    ),
                  ]
                ),
              child: widget.libro.copertina == ""
                  ? Image.asset(
                'assets/noImage.png',
                width: 150,
                height: 190,
              )
                  : Image.file(
                File(widget.libro.copertina!),
                width: 150,
                height: 190,
                fit: BoxFit.fill,
              ),
            ),
          ),

          const SizedBox(height: 30),
          Text(
            "Titolo: ${widget.libro.titolo}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 10),
          Text(
            "Autore: ${widget.libro.autore}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text(
                "Pagine lette: ",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              Flexible(
                child: SizedBox(
                  width: 54,
                  height: 38,
                  child: TextField(
                    keyboardType: TextInputType.number,
                    textAlign: TextAlign.center,
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(
                        bottom: 1,
                      ),
                      filled: true,
                      fillColor: Color.fromARGB(255, 248, 228, 215),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                    ),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 20),
                    controller: _pagineLetteController,
                    onChanged: (value) {
                      if (int.parse(value) > widget.libro.pagine) {
                        _pagineLetteController.text =
                            widget.libro.pagine.toString();
                      }
                    },
                  ),
                ),
              ),
              Text(
                " / ${widget.libro.pagine}",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            widget.libro.genere != ""
                ? "Genere: ${widget.libro.genere}"
                : "Nessun genere specificato",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 10),
          Text(
            widget.libro.paroleChiave != ""
                ? "Parole chiave: ${widget.libro.paroleChiave}"
                : "Nessuna parola chiave specificata",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
          ),
          const SizedBox(height: 10),
          TextField(
            style: const TextStyle(fontSize: 15),
            controller: _recensioneController,
            decoration: const InputDecoration(
                labelText: 'Recensione', labelStyle: TextStyle(fontSize: 20)),
          ),
          const SizedBox(height: 50),
          ElevatedButton(
            onPressed: _updateLibro,
            child: const Text('Conferma modifiche',
                style: TextStyle(fontSize: 20)),
          ),
        ],
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () => DatabaseHelper.instance
                .deleteLibro(widget.libro.id)
                .then((value) => Navigator.pop(context)),
            tooltip: 'Elimina libro',
            heroTag: "btnDelete",
            child: const Icon(Icons.delete),
          ),
          const SizedBox(height: 15),
          FloatingActionButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => Aggiunta(libroToEdit: widget.libro)),
              );
            },
            tooltip: 'Modifica informazioni libro',
            heroTag: "btnEdit",
            child: const Icon(Icons.edit),
          ),
        ],
      ),
    );
  }
}
