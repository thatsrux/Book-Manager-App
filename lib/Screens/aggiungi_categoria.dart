import 'package:flutter/material.dart';
import '../DataModel/libro.dart';
import '../Services/database_helper.dart';

class AggiuntaCategorie extends StatefulWidget {
  const AggiuntaCategorie({super.key, this.libroToEdit});

  final Libro? libroToEdit;

  @override
  State<AggiuntaCategorie> createState() => _AggiuntaCategorieState();
}

class _AggiuntaCategorieState extends State<AggiuntaCategorie> {
  final TextEditingController _categorieController = TextEditingController();
  List<LibroCB> _libri = [];

  @override
  void initState() {
    super.initState();
    _fetchLibri();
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
        final pagine = maps[i]['pagine'];
        final genere = maps[i]['genere'];
        return LibroCB(
          id: id as int,
          titolo: titolo as String,
          autore: autore as String,
          pagine: pagine as int,
          genere: genere != null ? genere as String : "",
        );
      });
    });
  }

  Future<void> _salvaCategoria() async {
    if (_categorieController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text(
          'Inserisci una nuova categoria.',
          style: TextStyle(fontSize: 20),
        ),
      ));
      return;
    }

    final db = DatabaseHelper.instance;
    try {
      // La nuova categoria viene aggiunta ai libri selezionati
      final selectedLibri = _libri.where((libro) => libro.isChecked).toList();
      if (selectedLibri.isNotEmpty) {
        for (final libro in selectedLibri) {
          if (libro.genere != null) {
            final newGenere = libro.genere!.isNotEmpty
                ? '${libro.genere}, ${_categorieController.text}'
                : _categorieController.text;
            await db.database.then((db) {
              db.update('libri', {'genere': newGenere},
                  where: 'id = ?', whereArgs: [libro.id]);
            });
          }
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            // Viene mostrato un messaggio di errore se non viene selezionato alcun libro
            content: Text(
          'Devi scegliere almeno un libro da aggiungere nella nuova categoria.',
          style: TextStyle(fontSize: 20),
        )));
        return;
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        // Viene mostrato un messaggio di successo se la categoria viene aggiunta correttamente
        const SnackBar(
          content: Text(
            'Categoria aggiunta con successo',
            style: TextStyle(fontSize: 20),
          ),
        ),
      );
      if (!mounted) return;
      // la schermata viene chiusa
      Navigator.of(context).pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          // Viene mostrato un messaggio di errore se la categoria non viene aggiunta correttamente
          content: Text(
        'Errore nel salvataggio della categoria',
        style: TextStyle(fontSize: 20),
      )));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aggiungi categoria'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: TextField(
              controller: _categorieController,
              decoration: const InputDecoration(
                  labelText: 'Nuova Categoria:',
                  labelStyle: TextStyle(fontSize: 20)),
            ),
          ),
          Expanded(
            child: ListView.builder(
              // Vengono mostrati tutti i libri presenti nel database
              shrinkWrap: true,
              primary: false,
              padding: const EdgeInsets.all(10),
              itemCount: _libri.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(_libri[index].titolo,
                      style: const TextStyle(fontSize: 20)),
                  value: _libri[index].isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      // Viene aggiornato lo stato del libro selezionato, in modo da poterlo aggiungere alla nuova categoria
                      _libri[index].isChecked = value!;
                    });
                  },
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.only(top: 10, bottom: 10),
            child: ElevatedButton(
              onPressed: _salvaCategoria,
              child: const Text(
                'Salva Categoria',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LibroCB extends Libro {
  bool isChecked;

  LibroCB({
    super.id,
    required super.titolo,
    required super.autore,
    required super.pagine,
    super.genere,
    this.isChecked = false,
  });
}
