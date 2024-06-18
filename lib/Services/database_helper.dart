import '../DataModel/libro.dart';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'dart:typed_data';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async => _database ??= await _initDatabase();

  Future<Database> _initDatabase() async {
    return openDatabase(
      join(await getDatabasesPath(), 'mylibrary_database.db'),
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE libri(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, titolo TEXT, autore TEXT, copertina TEXT, pagine INTEGER, pagineLette INTEGER, genere TEXT, recensione TEXT, paroleChiave TEXT);',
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
            'id': id as int,
            'titolo': titolo as String,
            'autore': autore as String,
            'copertina': copertina as String,
            'pagine': pagine as int,
            'pagineLette': pagineLette as int,
            'genere': genere as String,
            'recensione': recensione as String,
            'paroleChiave': paroleChiave as String
          } in libriMaps)
        Libro(id: id, titolo: titolo, autore: autore, copertina: copertina, pagine: pagine, pagineLette: pagineLette, genere: genere, recensione: recensione, paroleChiave: paroleChiave),
    ];
  }
  // Tutti gli altri metodi
  // ...
}