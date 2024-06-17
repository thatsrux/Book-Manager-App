import 'package:flutter/material.dart';
import 'package:mobile/aggiunta.dart';

import 'libro.dart';
import 'database_helper.dart';

class Home extends StatelessWidget {
  final theme;
  const Home(this.theme, {super.key});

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
        final nome = maps[i]['nome'];
        final autore = maps[i]['autore'];
        final pagine = maps[i]['pagine'];
        final pagine_lette = maps[i]['pagine_lette'];
        return Libro(
            nome: nome as String,
            autore: autore as String,
            pagine: pagine as int,
            pagine_lette: pagine_lette as int);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          leading: const Icon(Icons.book),
          title: const Text('Sample Code'),
          actions: [Icon(Icons.account_circle)]),
      body: Column(children: [
        const Text('Bentornato Giasen! '),
        const Text('Cosa leggeremo oggi? '),
        const Text('Aggiunti di recente'),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisSpacing: 25,
              mainAxisSpacing: 15,
              crossAxisCount: 2,
            ),
            itemCount: _libri.length > 10 ? 10 : _libri.length,
            shrinkWrap: true,
            primary: false,
            padding: const EdgeInsets.all(20),
            itemBuilder: (context, index) {
              final libro = _libri[index];
              return Container(
                padding: const EdgeInsets.all(8),
                color: Colors.teal[100],
                child: Text('${libro.nome}, ${libro.autore}, ${libro.pagine}'),
              );
            },
          ),
        ),
        /* GridView.count(
          shrinkWrap: true,
          primary: false,
          padding: const EdgeInsets.all(20),
          crossAxisSpacing: 25,
          mainAxisSpacing: 15,
          crossAxisCount: 2,
          children: <Widget>[
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[100],
              child: const Text("He'd have you all unravel at the"),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[200],
              child: const Text('Heed not the rabble'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[300],
              child: const Text('Sound of screams but the'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[400],
              child: const Text('Who scream'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[500],
              child: const Text('Revolution is coming...'),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              color: Colors.teal[600],
              child: const Text('Revolution, they...'),
            ),
          ],
        )
        */
      ]),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Aggiunta()),
          ).then((_) {
            _fetchLibri();
          });
          ;
        },
        tooltip: 'Increment Counter',
        child: const Icon(Icons.add),
      ),
    );
  }
}
