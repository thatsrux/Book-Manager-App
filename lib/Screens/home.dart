import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile/Screens/aggiungi_libro.dart';
import 'package:mobile/Screens/info_libro.dart';

import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeState();
}

class HomeState extends State<Home> {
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
    // Vengono ordinati i libri in base all'id (incrementale) in modo decrescente, così da selezionare prima i libri più recenti

    setState(() {
      // Viene generata la lista dei libri a partire dai risultati della query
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
          dataAggiunta: DateTime.parse(dataAggiunta as String),
        );
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(children: [
        Container(
            padding: const EdgeInsets.only(left: 20, top: 20),
            child: const Text(
              "Bentornato!\nCosa leggeremo oggi?",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
            )),
        Container(
            padding: const EdgeInsets.only(left: 20, top: 20, bottom: 20),
            child: _libri.isEmpty
                ? const Text(
                    "Aggiungi un libro per iniziare!",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )
                : const Text(
                    "Aggiunti di recente",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
                  )),
        GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10,
            crossAxisCount:
                // Sa l'orientamento è landscape, allora la griglia avrà 4 colonne, altrimenti 2
                MediaQuery.of(context).orientation == Orientation.landscape
                    ? 4
                    : 2,
            // Aspect ratio modificato per gestire correttamente le dimensioni degli elementi
            childAspectRatio: 0.78,
          ),
          // Vengono mostrati solo gli 8 elementi più recenti
          itemCount: _libri.length > 8 ? 8 : _libri.length,

          // Per evitare che la griglia si estenda all'infinito
          shrinkWrap: true,
          primary: false,
          padding:
              const EdgeInsets.only(left: 10, right: 10, top: 0, bottom: 20),
          itemBuilder: (context, index) {
            final libro = _libri[index];
            return GestureDetector(
              // Se si clicca su un libro, si apre la pagina di dettaglio del libro
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => InfoLibro(libro: libro)),
                ).then((_) {
                  _fetchLibri();
                  // Quando si torna indietro dalla pagina di dettaglio del libro, si aggiornano i libri, così da mostrare i cambiamenti in tempo reale
                });
              },
              child: Column(
                children: [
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
        // Se si clicca sul pulsante, si apre la pagina di aggiunta di un nuovo libro
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Aggiunta()),
          ).then((_) {
            // Quando si torna indietro dalla pagina di aggiunta di un libro, si aggiornano i libri, così da mostrare il libro appena aggiunto
            _fetchLibri();
          });
        },
        tooltip: 'Nuovo libro',
        child: const Icon(Icons.add),
      ),
    );
  }
}
