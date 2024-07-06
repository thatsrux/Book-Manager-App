import 'package:flutter/material.dart';
import 'package:mobile/Services/database_helper.dart';

class Categorie extends StatelessWidget {
  final theme;
  const Categorie(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return const ScaffoldCategorie();
  }
}

class ScaffoldCategorie extends StatefulWidget {
  const ScaffoldCategorie({super.key});

  @override
  State<ScaffoldCategorie> createState() => _ScaffoldCategorieState();
}

class _ScaffoldCategorieState extends State<ScaffoldCategorie> {
  List<String> _categorie = [];

  @override
  void initState() {
    super.initState();
    _fetchCategorie();
  }

  Future<void> _fetchCategorie() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri', columns: ['genere']));

    setState(() {
      for (var map in maps) {
        final categories = map['genere'].split(',');
        categories.forEach((category) {
          if (!_categorie.contains(category.trim())) {
            _categorie.add(category.trim());
          }
        });
      }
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
              padding: const EdgeInsets.only(left: 30, top: 30, bottom: 30),
              child: const Text(
                "Le tue categorie",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
              )),
          ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: _categorie.length,
            itemBuilder: (BuildContext context, int index) {
              return Column(
                children: [
                  Container(
                      color: Colors.yellow,
                      padding: const EdgeInsets.only(left: 20)),
                  Text(
                    _categorie[index],
                    style: const TextStyle(
                        fontWeight: FontWeight.normal, fontSize: 25),
                  ),
                  Container(
                    color: Colors.yellow,
                    margin: const EdgeInsets.symmetric(vertical: 1),
                    height: 200,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: <Widget>[
                        Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          textBaseline: TextBaseline.ideographic,
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.only(left: 30),
                              child: Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: <Widget>[
                                    Container(
                                        padding: const EdgeInsets.all(90.0),
                                        width: 160,
                                        color: Colors.red),
                                    const Text('Titolo1',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                  ]),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
