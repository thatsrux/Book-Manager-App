import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Screens/Aggiunta.dart';
import 'package:mobile/Screens/impostazioniUtente.dart';
import 'package:mobile/Screens/infoLibro.dart';

import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldHome();
  }
}

class ScaffoldHome extends StatefulWidget {
  const ScaffoldHome({super.key});

  @override
  State<ScaffoldHome> createState() => _ScaffoldHomeState();
}

class _ScaffoldHomeState extends State<ScaffoldHome> {
  List<Libro> _libri = [];

  @override
  void initState() {
    super.initState();
    _fetchLibri();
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
          dataAggiunta: DateTime.parse(dataAggiunta as String),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text(
            'Book Manager',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const ImpostazioniUtente()),
                );
              },
              child: Container(
                margin: const EdgeInsets.only(right: 18),
                child: const Icon(Icons.account_circle),
              ),
            )
          ]),
      body: ListView(children: [
        Container(
            padding: const EdgeInsets.only(left: 20, top: 20),
            child: const Text(
              "Bentornato!\nCosa leggeremo oggi?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            )),
        Container(
            padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
            child: const Text(
              "Aggiunti di recente",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            )),
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10,
            crossAxisCount:
                MediaQuery.of(context).orientation == Orientation.landscape
                    ? 4
                    : 2,
            childAspectRatio: 0.8,
          ),
          itemCount: _libri.length > 10 ? 10 : _libri.length,
          shrinkWrap: true,
          primary: false,
          padding:
              const EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 20),
          itemBuilder: (context, index) {
            final libro = _libri[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => InfoLibro(libro: libro)),
                ).then((_) {
                  _fetchLibri();
                });
              },
              child: Column(
                children: [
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
                    child: libro.copertina == ""
                        ? Image.asset(
                            'assets/noImage.png',
                            width: 150,
                            height: 190,
                            fit: BoxFit.fill,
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
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          overflow: TextOverflow.ellipsis)),
                  Text(libro.autore,
                      style: const TextStyle(
                          fontSize: 15, overflow: TextOverflow.ellipsis)),
                ],
              ),
            );
          },
        ),
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Aggiunta()),
          ).then((_) {
            _fetchLibri();
          });
        },
        tooltip: 'Aggiungi un nuovo libro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
