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
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps = await db.database.then((db) => db.query('libri', orderBy: 'id DESC'));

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
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Inserisci una nuova categoria')));
      return;
    }

    final db = DatabaseHelper.instance;
    try {
      await db.database.then((db) {
        db.insert('categorie', {'nome': _categorieController.text});
      });

      final selectedLibri = _libri.where((libro) => libro.isChecked).toList();
      for (final libro in selectedLibri) {
        if(libro.genere != null) {
          final newGenere = libro.genere!.isNotEmpty ? '${libro
              .genere}, ${_categorieController.text}' : _categorieController
              .text;
          await db.database.then((db) {
            db.update('libri', {'genere': newGenere}, where: 'id = ?',
                whereArgs: [libro.id]);
          });
        }
      }

      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Categoria aggiunta con successo')));

      Navigator.of(context).pop();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Errore nel salvataggio della categoria')));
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
          TextField(
            controller: _categorieController,
            decoration: const InputDecoration(labelText: 'Nuova Categoria:'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _libri.length,
              itemBuilder: (context, index) {
                return CheckboxListTile(
                  title: Text(_libri[index].titolo),
                  value: _libri[index].isChecked,
                  onChanged: (bool? value) {
                    setState(() {
                      _libri[index].isChecked = value!;
                    });
                  },
                );
              },
            ),
          ),
          ElevatedButton(
            onPressed: _salvaCategoria,
            child: const Text('Salva Categoria'),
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
