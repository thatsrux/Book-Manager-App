import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Screens/AggiuntaCategorie.dart';
import 'package:mobile/Screens/InfoLibro.dart';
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
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['genere']));

    setState(() {
      _categorie.clear(); // Clear the list before fetching the categories again
      for (var map in maps) {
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
            ultimaModifica: DateTime.parse(ultimaModifica as String),
            dataAggiunta: DateTime.parse(dataAggiunta as String));
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Categorie',
              style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 18),
              child: const Icon(Icons.account_circle),
            )
          ]),
      body: ListView(
        children: <Widget>[
          Container(
              padding: EdgeInsets.all(20),
              child: const Text(
                "Le tue categorie",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              )),
          ListView.builder(
            padding: EdgeInsets.only(bottom: 30),
            shrinkWrap: true,
            primary: false,
            itemCount: _categorie.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  Divider(
                    color: Color.fromARGB(200, 222, 184, 135),
                    indent: 20,
                    endIndent: 20,
                  ),
                  Text(
                    "${_categorie[index]} (${_libri.where((libro) => libro.genere!.contains(_categorie[index])).length})",
                    style: const TextStyle(
                        fontWeight: FontWeight.w500, fontSize: 25),
                  ),
                  Container(
                    height: 280,
                    child: ListView.builder(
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
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      InfoLibro(libro: libro)),
                            ).then((_) {
                              _fetchCategorie();
                              _fetchLibri();
                            });
                          },
                          child: Container(
                            margin: EdgeInsets.only(left: 15, right: 15),
                            width: 150,
                            child: Column(
                              children: [
                                SizedBox(height: 10),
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
                                          'assets/noImage.png',
                                          width: 150,
                                          height: 190,
                                        )
                                      : Image.file(
                                          File(libro.copertina!),
                                          width: 150,
                                          height: 190,
                                          fit: BoxFit.fill,
                                        ),
                                ),
                                SizedBox(height: 5),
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
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AggiuntaCategorie()),
          ).then((_) {
            _fetchCategorie();
            _fetchLibri();
          });
        },
        tooltip: 'Aggiungi un nuovo libro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
