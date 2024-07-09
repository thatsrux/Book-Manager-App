import 'package:flutter/material.dart';
import 'package:mobile/Screens/info_libro.dart';

import '../DataModel/libro.dart';
import '../Services/database_helper.dart';
import 'dart:io';

class Cerca extends StatefulWidget {
  const Cerca({super.key});

  @override
  State<Cerca> createState() => _ListFilterState();
}

class _ListFilterState extends State<Cerca> {
  List<Libro> _libri = [];
  final List<String> _autori = [];
  final List<String> _categorie = [];
  RangeValues _currentRangeValues = const RangeValues(0, 100);
  final ButtonStyle style =
      ElevatedButton.styleFrom(textStyle: const TextStyle(fontSize: 20));
  String filterParolaChiave = "";
  List<Libro> filteredBooks = [];
  List<String> authorfilters = [];
  List<String> generefilters = [];

  Future<void> _fetchAutori() async {
    // Vengono recuperati tutti gli autori presenti nel database
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['autore']));

    setState(() {
      _autori
          .clear(); // Prima di aggiungere gli autori, la lista viene svuotata, così da eliminare refusi
      for (var map in maps) {
        final autori = map['autore'].split(',');
        autori.forEach((category) {
          final trimmedCategory = category.trim();
          if (trimmedCategory.isNotEmpty &&
              !_autori.contains(trimmedCategory)) {
            _autori.add(trimmedCategory);
          }
        });
      }
    });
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
  void initState() {
    super.initState();
    initLibri();
  }

  void initLibri() async {
    await _fetchLibri();
    await _fetchAutori();
    await _fetchCategorie();
    filterBooksByArgs("", [], []);
  }

  // Funzione per la ricerca
  void filterBooksByArgs(String parolaChiave, List<String> authorfilters,
      List<String> generefilters) {
    setState(() {
      filterParolaChiave = parolaChiave;
      // Per il filtraggio viene utilizzato il metodo where()
      if (filterParolaChiave.isEmpty &&
          authorfilters.isEmpty &&
          generefilters.isEmpty &&
          _currentRangeValues.start == 0 &&
          _currentRangeValues.end == 100) {
        filteredBooks = _libri;
      } else {
        filteredBooks = _libri
            .where((book) =>
                (book.paroleChiave!
                        .toString()
                        .toLowerCase()
                        .contains(filterParolaChiave.toLowerCase()) ||
                    book.titolo
                        .toString()
                        .toLowerCase()
                        .contains(filterParolaChiave.toLowerCase())
                )
                    &&
                ((authorfilters.isNotEmpty
                        ? authorfilters
                            .any((filter) => book.autore.contains(filter))
                        : true) &&
                    (generefilters.isNotEmpty
                        ? generefilters
                            .any((filter) => book.genere!.contains(filter))
                        : true) &&
                    ((_currentRangeValues.end >=
                            (book.pagineLette! / book.pagine) * 100) &&
                        _currentRangeValues.start <=
                            (book.pagineLette! / book.pagine) * 100)))
            .toList();
      }
    });
  }

  List<Widget> autoriChips(int parte) {
    // Funzione per la creazione dei chips per gli autori
    List<String> autoriMezza = [];
    int i;
    int meta = _autori.length ~/ 2;
    int max = _autori.length;
    if (parte == 1) {
      i = 0;
      max = meta;
    } else {
      i = meta;
    }
    while (i < max) {
      autoriMezza.add(_autori[i]);
      i++;
    }
    return autoriMezza.map((String cardText) {
      return Row(children: [
        FilterChip(
          label: Text(cardText),
          selected: authorfilters.contains(cardText),
          onSelected: (bool selected) {
            setAutoreChipsState(selected, cardText);
          },
        ),
        const SizedBox(width: 5)
      ]);
    }).toList();
  }

  List<Widget> genereChips(int parte) {
    // Funzione per la creazione dei chips per i generi
    List<String> autoriMezza = [];
    int i;
    int meta = _categorie.length ~/ 2;
    int max = _categorie.length;
    if (parte == 1) {
      i = 0;
      max = meta;
    } else {
      i = meta;
    }
    while (i < max) {
      autoriMezza.add(_categorie[i]);
      i++;
    }
    return autoriMezza.map((String cardText) {
      return Row(children: [
        FilterChip(
          label: Text(cardText),
          selected: generefilters.contains(cardText),
          onSelected: (bool selected) {
            setGenereChipsState(selected, cardText);
          },
        ),
        const SizedBox(width: 5)
      ]);
    }).toList();
  }

  void setGenereChipsState(bool selected, String cardText) {
    setState(() {
      if (selected) {
        // Se il chip è selezionato, viene aggiunto alla lista dei filtri
        generefilters.add(cardText);
        filterBooksByArgs(filterParolaChiave, authorfilters, generefilters);
      } else {
        generefilters.remove(cardText);
        filterBooksByArgs(filterParolaChiave, authorfilters, generefilters);
      }
    });
  }

  void setAutoreChipsState(bool selected, String cardText) {
    setState(() {
      if (selected) {
        // Se il chip è selezionato, viene aggiunto alla lista dei filtri
        authorfilters.add(cardText);
        filterBooksByArgs(filterParolaChiave, authorfilters, generefilters);
      } else {
        authorfilters.remove(cardText);
        filterBooksByArgs(filterParolaChiave, authorfilters, generefilters);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  style: const TextStyle(fontSize: 20),
                  decoration: const InputDecoration(
                    hintText: 'Cerca libro per titolo o parola chiave',
                    hintStyle: TextStyle(fontSize: 20),
                  ),
                  // Ogni volta che viene cambiato il testo la funzione viene richiamata
                  onChanged: (String newText) {
                    filterBooksByArgs(newText, authorfilters, generefilters);
                  },
                ),
              ),
// Filtro per Autore
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text('Filtra per autore',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 5.0),
                    SizedBox(
                      height: autoriChips(1).isEmpty
                          ? (autoriChips(2).isEmpty ? 30 : 58)
                          : 110,
                      child: ListView(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(5),
                        scrollDirection: Axis.horizontal,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.only(left: 10, right: 10),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  autoriChips(1).isEmpty &&
                                          autoriChips(2).isEmpty
                                      ? const Text("Nessun autore disponibile")
                                      : const SizedBox(height: 0),
                                  Row(
                                    children: autoriChips(1),
                                  ),
                                  Row(
                                    children: autoriChips(2),
                                  )
                                ]),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              // Filtra per Genere
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    const Text('Filtra per genere',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 5.0),
                    SizedBox(
                      height: genereChips(1).isEmpty
                          ? (genereChips(2).isEmpty ? 30 : 58)
                          : 110,
                      child: ListView(
                        shrinkWrap: true,
                        padding: const EdgeInsets.all(5),
                        scrollDirection: Axis.horizontal,
                        children: <Widget>[
                          Container(
                            margin: const EdgeInsets.only(left: 10, right: 10),
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  genereChips(1).isEmpty &&
                                          genereChips(2).isEmpty
                                      ? const Text("Nessun genere disponibile")
                                      : const SizedBox(height: 0),
                                  Row(
                                    children: genereChips(1),
                                  ),
                                  Row(
                                    children: genereChips(2),
                                  )
                                ]),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Sliders
              const Text('Seleziona la percentuale di lettura del libro',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              Container(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: RangeSlider(
                  onChangeStart: (RangeValues startValues) {
                    filterBooksByArgs(
                        filterParolaChiave, authorfilters, generefilters);
                  },
                  onChangeEnd: (RangeValues startValues) {
                    filterBooksByArgs(
                        filterParolaChiave, authorfilters, generefilters);
                  },
                  values: _currentRangeValues,
                  max: 100,
                  divisions: 5,
                  labels: RangeLabels(
                    _currentRangeValues.start.round().toString(),
                    _currentRangeValues.end.round().toString(),
                  ),
                  onChanged: (RangeValues values) {
                    setState(() {
                      _currentRangeValues = values;
                    });
                  },
                ),
              ),
              ElevatedButton(
                style: style,
                onPressed: () {
                  setState(() {
                    authorfilters = [];
                    generefilters = [];
                    _currentRangeValues = const RangeValues(0, 100);
                  });
                  filterBooksByArgs(
                      filterParolaChiave, authorfilters, generefilters);
                },
                child: const Text('Reset filtri'),
              ),
              const SizedBox(height: 10),
              authorfilters.isEmpty
                  ? const SizedBox(height: 0)
                  : Container(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 20),
                      child: Text(
                        'Autori selezionati: ${authorfilters.map((String e) => e).join(', ')}',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w400),
                      ),
                    ),
              generefilters.isEmpty
                  ? const SizedBox(height: 0)
                  : Container(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 20),
                      child: Text(
                        'Generi selezionati: ${generefilters.map((String e) => e).join(', ')}',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w400),
                      ),
                    ),
              const Text(
                'Libri trovati',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              for (var book in filteredBooks) _buildBookCard(book, context),
            ],
          ),
        ),
      ),
    );
  }

  // Generazione della card per i libri
  Widget _buildBookCard(Libro book, BuildContext context) {
    return GestureDetector(
      // Quando si clicca su un libro, si apre la pagina di dettaglio
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => InfoLibro(libro: book)),
        ).then((_) {
          // Quando si torna indietro dalla pagina di dettaglio, si aggiornano i libri, così da mostrare i cambiamenti in tempo reale
          initLibri();
        });
      },
      child: SizedBox(
        width: 500,
        child: Card(
          elevation: 5,
          margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Center(
                  child: book.copertina == ""
                      // Se il libro non ha una copertina, viene mostrata un'immagine di default
                      ? Image.asset(
                          'assets/noImage.png',
                          width: 80,
                          fit: BoxFit.fill,
                        )
                      // Altrimenti viene mostrata la copertina del libro
                      : Image.file(
                          File(book.copertina!),
                          height: 102,
                          width: 80,
                          fit: BoxFit.fill,
                        ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        book.titolo,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Autore: ${book.autore}',
                        style: const TextStyle(
                            fontSize: 16,
                            color: Color.fromARGB(255, 54, 126, 56)),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        book.paroleChiave == ""
                            ? 'Nessuna parola chiave specificata'
                            : 'Parole chiave: ${book.paroleChiave}',
                        softWrap: true,
                        style: const TextStyle(
                            fontSize: 16, color: Color.fromARGB(255, 87, 0, 0)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
