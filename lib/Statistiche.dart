import 'package:flutter/material.dart';
import 'libro.dart';
import 'database_helper.dart';

class Statistiche extends StatefulWidget {
  final theme;
  const Statistiche(this.theme, {super.key});

  @override
  State<Statistiche> createState() => _StatisticheState();
}

class _StatisticheState extends State<Statistiche> {
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _autoreController = TextEditingController();
  final TextEditingController _pagineController = TextEditingController();
  final TextEditingController _pagine_letteController = TextEditingController();
  List<Libro> _libri = [];

  @override
  void initState() {
    super.initState();
    _fetchLibri();
  }

  Future<void> _fetchLibri() async {
    final db = DatabaseHelper.instance;
    final List<Map<String, dynamic>> maps =
        await db.database.then((db) => db.query('libri'));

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
  
  Future<void> _addLibro() async {
    final nome = _nomeController.text;
    final autore = _autoreController.text;
    final pagine = int.parse(_pagineController.text);
    final pagine_lette = int.parse(_pagine_letteController.text);

    final libro =
        Libro(nome: nome, autore: autore, pagine: pagine, pagine_lette: pagine_lette);
    await DatabaseHelper.instance.insertLibro(libro);
    _fetchLibri();

    _nomeController.clear();
    _autoreController.clear();
    _pagineController.clear();
    _pagine_letteController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Libri'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nomeController,
            decoration: InputDecoration(labelText: 'Nome'),
          ),
          TextField(
            controller: _autoreController,
            decoration: InputDecoration(labelText: 'Autore'),
          ),
          TextField(
            controller: _pagineController,
            decoration: InputDecoration(labelText: 'Pagine'),
            keyboardType: TextInputType.number,
          ),
          TextField(
            controller: _pagine_letteController,
            decoration: InputDecoration(labelText: 'Pagine Lette'),
          ),
          ElevatedButton(
            onPressed: _addLibro,
            child: Text('Aggiungi un Libro'),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _libri.length,
              itemBuilder: (context, index) {
                final libro = _libri[index];
                return ListTile(
                  title: Text(libro.nome),
                  subtitle: Text(
                      '${libro.nome}, ${libro.autore}, ${libro.pagine}'),
                );
              },
            ),
          ),
        ],
      ),
    );
}
}


/*
class Statistiche extends StatelessWidget{
  final theme;
  const Statistiche(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.all(8.0),
      child: SizedBox.expand(
        child: Center(
          child: Text(
            'Stats',
            style: theme.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}
*/
