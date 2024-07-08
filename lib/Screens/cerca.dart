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
  List<Libro> filteredProducts = [];
  List<String> authorfilters = [];
  List<String> generefilters = [];

  Future<void> _fetchAutori() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['autore']));

    setState(() {
      _autori.clear(); // Clear the list before fetching the categories again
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
  void initState() {
    // Initialize the filtered
    // list with all products
    super.initState();
    initLibri();
  }

  void initLibri() async {
    await _fetchLibri();
    await _fetchAutori();
    await _fetchCategorie();
    filterProductsByArgs("", [], []);
  }

  // Function to filter products by key values, author and categories
  void filterProductsByArgs(String parolaChiave, List<String> authorfilters,
      List<String> generefilters) {
    setState(() {
      filterParolaChiave = parolaChiave;
      // Use the 'where' method to
      // filter products
      if (filterParolaChiave.isEmpty &&
          authorfilters.isEmpty &&
          generefilters.isEmpty &&
          _currentRangeValues.start == 0 &&
          _currentRangeValues.end == 100) {
        filteredProducts = _libri;
      } else {
        filteredProducts = _libri
            .where((product) =>
                product.paroleChiave!
                    .toString()
                    .toLowerCase()
                    .contains(filterParolaChiave.toLowerCase()) &&
                ((authorfilters.isNotEmpty
                        ? authorfilters
                            .any((filter) => product.autore.contains(filter))
                        : true) &&
                    (generefilters.isNotEmpty
                        ? generefilters
                            .any((filter) => product.genere!.contains(filter))
                        : true) &&
                    ((_currentRangeValues.end >=
                            (product.pagineLette! / product.pagine) * 100) &&
                        _currentRangeValues.start <=
                            (product.pagineLette! / product.pagine) * 100)))
            .toList();
      }
    });
  }

  List<Widget> autoriChips(int parte) {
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
        generefilters.add(cardText);
        filterProductsByArgs(filterParolaChiave, authorfilters, generefilters);
      } else {
        generefilters.remove(cardText);
        filterProductsByArgs(filterParolaChiave, authorfilters, generefilters);
      }
    });
  }

  void setAutoreChipsState(bool selected, String cardText) {
    setState(() {
      if (selected) {
        authorfilters.add(cardText);
        filterProductsByArgs(filterParolaChiave, authorfilters, generefilters);
      } else {
        authorfilters.remove(cardText);
        filterProductsByArgs(filterParolaChiave, authorfilters, generefilters);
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
                    hintText: 'Cerca libro per parola chiave',
                    hintStyle: TextStyle(fontSize: 20),
                  ),
                  // Call the filtering function
                  // on text change
                  onChanged: (String newText) {
                    filterProductsByArgs(newText, authorfilters, generefilters);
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
                      height: 110,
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
                    const SizedBox(height: 10.0),
                    Container(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 20),
                      child: Text(
                        'Autori selezionati: ${authorfilters.map((String e) => e).join(', ')}',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w400),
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
                      height: 110,
                      //maxHeight: 110,
                      //  constraints:
                      //    const BoxConstraints(maxHeight: 110, minHeight: 0.0),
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
                    const SizedBox(height: 10.0),
                    Container(
                      padding: const EdgeInsets.only(
                          left: 20, right: 20, bottom: 20),
                      child: Text(
                        'Generi selezionati: ${generefilters.map((String e) => e).join(', ')}',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w400),
                      ),
                    ),
                  ],
                ),
              ),

              // Sliders
              const Text('Seleziona la percentuale lettura del libro',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              Container(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: RangeSlider(
                  onChangeStart: (RangeValues startValues) {
                    filterProductsByArgs(
                        filterParolaChiave, authorfilters, generefilters);
                  },
                  onChangeEnd: (RangeValues startValues) {
                    filterProductsByArgs(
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
                    filterParolaChiave = "";
                    authorfilters = [];
                    generefilters = [];
                    _currentRangeValues = const RangeValues(0, 100);
                  });
                  filterProductsByArgs(
                      filterParolaChiave, authorfilters, generefilters);
                },
                child: const Text('Reset filtri'),
              ),
              const SizedBox(height: 15),
              const Text(
                'Libri trovati',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              for (var product in filteredProducts)
                _buildProductCard(product, context),
            ],
          ),
        ),
      ),
    );
  }

  // Function to build a product card
  Widget _buildProductCard(Libro product, BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => InfoLibro(libro: product)),
        ).then((_) {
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
                  child: product.copertina == ""
                      ? Image.asset(
                          'assets/noImage.png',
                          width: 80,
                          fit: BoxFit.fill,
                        )
                      : Image.file(
                          File(product.copertina!),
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
                        product.titolo,
                        style: const TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Autore: ${product.autore}',
                        style:
                            const TextStyle(fontSize: 16, color: Colors.green),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'Parole chiave: ${product.paroleChiave}',
                        softWrap: true,
                        style:
                            const TextStyle(fontSize: 16, color: Colors.blue),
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
