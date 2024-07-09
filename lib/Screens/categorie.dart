import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Screens/aggiungi_categoria.dart';
import 'package:mobile/Screens/info_libro.dart';
import 'package:mobile/Services/database_helper.dart';
import '../DataModel/libro.dart';

class Categorie extends StatefulWidget {
  const Categorie({super.key});

  @override
  State<Categorie> createState() => _CategorieState();
}

class _CategorieState extends State<Categorie> {
  final List<String> _categorie = [];
  List<Libro> _libri = [];

  @override
  void initState() {
    super.initState();
    _fetchCategorie();
    _fetchLibri();
  }

  Future<void> _fetchCategorie() async {
    // Vengono recuperate tutte le categorie presenti nel database
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['genere']));

    setState(() {
      _categorie
          .clear(); // Prima di aggiungere le categorie, la lista viene svuotata, così da eliminare refusi
      for (var map in maps) {
        // Le categorie vengono splittate in base alla virgola e aggiunte alla lista
        final categories = map['genere'].split(',');
        categories.forEach((category) {
          final trimmedCategory = category.trim();
          if (trimmedCategory.isNotEmpty &&
              !_categorie.contains(trimmedCategory)) {
            _categorie.add(trimmedCategory);
          }
        });
      }
    });
  }

  Future<void> _fetchLibri() async {
    // Vengono recuperati tutti i libri presenti nel database
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', orderBy: 'id DESC'));

    setState(() {
      _libri = List.generate(maps.length, (i) {
        final id = maps[i]['id'];
        final titolo = maps[i]['titolo'];
        final autore = maps[i]['autore'];
        final copertina = maps[i]['copertina'];
        final pagine = maps[i]['pagine'];
        final pagineLette = maps[i]['pagineLette'];
        final genere = maps[i]['genere'];
        final paroleChiave = maps[i]['paroleChiave'];
        final recensione = maps[i]['recensione'];
        final descrizione = maps[i]['descrizione'];
        final ultimaModifica = maps[i]['ultimaModifica'];
        final dataAggiunta = maps[i]['dataAggiunta'];
        return Libro(
            id: id as int,
            titolo: titolo as String,
            autore: autore as String,
            copertina: copertina != null ? copertina as String : "",
            pagine: pagine as int,
            pagineLette: pagineLette as int,
            genere: genere != null ? genere as String : "",
            paroleChiave: paroleChiave != null ? paroleChiave as String : "",
            recensione: recensione != null ? recensione as String : "",
            descrizione: descrizione != null ? descrizione as String : "",
            ultimaModifica: DateTime.parse(ultimaModifica as String),
            dataAggiunta: DateTime.parse(dataAggiunta as String));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: <Widget>[
          Container(
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 10),
              child: const Text(
                "Le tue categorie",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              )),
          Container(
              padding: const EdgeInsets.all(20),
              child: _categorie.isEmpty
                  ? const Text(
                "Non hai ancora aggiunto una categoria!",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              )
                  :
                  const SizedBox(),
          ),
          ListView.builder(
            // Vengono create le liste di tutte le categorie presenti
            padding: const EdgeInsets.only(bottom: 30),
            shrinkWrap: true,
            primary: false,
            itemCount: _categorie.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  const Divider(
                    color: Color.fromARGB(200, 222, 184, 135),
                    indent: 20,
                    endIndent: 20,
                  ),
                  Text(
                    // Viene mostrato il nome della categoria e il numero di libri presenti in essa
                    "${_categorie[index]} (${_libri.where((libro) => libro.genere!.contains(_categorie[index])).length})",
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 25),
                  ),
                  SizedBox(
                    height: 280,
                    child: ListView.builder(
                      // Per ogni categoria, vengono mostrati i libri presenti
                      scrollDirection: Axis.horizontal,
                      itemCount: _libri
                          .where((libro) =>
                              libro.genere!.contains(_categorie[index]))
                          .length,
                      itemBuilder: (context, indexLibro) {
                        final libro = _libri
                            .where((libro) =>
                                libro.genere!.contains(_categorie[index]))
                            .elementAt(indexLibro);
                        return GestureDetector(
                          // Anche da questa schermata è possibile accedere alle informazioni di un libro
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      InfoLibro(libro: libro)),
                            ).then((_) {
                              // Quando si torna indietro dalla pagina di dettaglio del libro, si aggiornano i libri, così da mostrare i cambiamenti in tempo reale
                              _fetchCategorie();
                              _fetchLibri();
                            });
                          },
                          child: Container(
                            margin: const EdgeInsets.only(left: 15, right: 15),
                            width: 150,
                            child: Column(
                              children: [
                                const SizedBox(height: 10),
                                Container(
                                  decoration: BoxDecoration(boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.3),
                                      spreadRadius: 4,
                                      blurRadius: 4,
                                    ),
                                  ]),
                                  child: libro.copertina == ""
                                      ? Image.asset(
                                          // Se il libro non ha una copertina, viene mostrata un'immagine di default
                                          'assets/noImage.png',
                                          width: 150,
                                          height: 190,
                                        )
                                      : Image.file(
                                          // Altrimenti viene mostrata la copertina del libro
                                          File(libro.copertina!),
                                          width: 150,
                                          height: 190,
                                          fit: BoxFit.fill,
                                        ),
                                ),
                                const SizedBox(height: 5),
                                Text(libro.titolo,
                                    softWrap: true,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                        overflow: TextOverflow.ellipsis)),
                                Text(libro.autore,
                                    style: const TextStyle(
                                        fontSize: 15,
                                        overflow: TextOverflow.ellipsis)),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Se si clicca sul pulsante, si apre la pagina di aggiunta di una nuova categoria
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AggiuntaCategorie()),
          ).then((_) {
            // Quando si torna indietro dalla pagina di aggiunta di una nuova categoria, si aggiornano le categorie e i libri, così da mostrare i cambiamenti in tempo reale
            _fetchCategorie();
            _fetchLibri();
          });
        },
        tooltip: 'Nuova categoria',
        child: const Icon(Icons.add),
      ),
    );
  }
}
