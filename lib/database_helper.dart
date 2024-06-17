import 'libro.dart';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async => _database ??= await _initDatabase();

  Future<Database> _initDatabase() async {
    return openDatabase(
      join(await getDatabasesPath(), 'libri_database.db'),
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE libri(nome TEXT PRIMARY KEY, autore TEXT, pagine INTEGER, pagine_lette INTEGER)'
          'CREATE TABLE utente(nome TEXT PRIMARY KEY',
        );
      },
      version: 1,
    );
  }

  Future<void> insertLibro(Libro libro) async {
    final db = await database;
    await db.insert(
      'libri',
      libro.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }


  // Definizione della funzione per recuperare tutti gli utenti
  Future<List<Libro>> libri() async {
    final db = await database;

    // Query della tabella per tutti gli utenti
    final List<Map<String, Object?>> libriMaps = await db.query('libri');

    // Ogni elemnto della lista è una mappa, convertiamo
    // ognuno di esso in un Utente; possiamo anche implementare un metodo
    // in Utente per farlo (es, Utente.fromMap(mappa))
    return [
      for (final {
            'nome': nome as String,
            'autore': autore as String,
            'pagine': pagine as int,
            'pagine_lette': pagine_lette as int,
          } in libriMaps)
        Libro(nome: nome, autore: autore, pagine: pagine, pagine_lette: pagine_lette),
    ];
  }
  // Tutti gli altri metodi
  // ...
}