import '../DataModel/libro.dart';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  DatabaseHelper._privateConstructor();
  static final DatabaseHelper instance = DatabaseHelper._privateConstructor();

  static Database? _database;
  Future<Database> get database async => _database ??= await _initDatabase();

  Future<Database> _initDatabase() async {
    return openDatabase(
      // Definiamo il path del database; join è della libreria path,
      // è utile a definire correttamente il path (es, si occupa
      // di inserire ad esempio il path divider /)
      join(await getDatabasesPath(), 'mylibrary_database.db'),
      // Quando il db viene creato, inseriamo la tabella
      onCreate: (db, version) {
        db.execute(
          'CREATE TABLE libri(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, titolo TEXT, autore TEXT, copertina TEXT, pagine INTEGER, pagineLette INTEGER, genere TEXT, recensione TEXT, descrizione TEXT, paroleChiave TEXT, ultimaModifica TEXT, dataAggiunta TEXT);',
        );
      },
      // La versione è utile nel caso in cui vogliamo fare
      // upgrade/downgrade del database
      version: 1,
    );
  }

  // Definizione della funzione per inserire un libro
  Future<void> insertLibro(Libro libro) async {
    // Riferimento al database
    final db = await database;

    // Inseriamo il libro nella tabella; conclictAlgorithm specifica
    // cosa fare nel caso di un inserimento ripetuto; in questo caso,
    // lo rimpiazza col nuovo
    await db.insert(
      'libri',
      libro.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> resetDB() async {
    // Riferimento al database
    final db = await database;
    
    await db.execute(
      'DROP TABLE IF EXISTS libri;',
    );
    await db.execute(
          'CREATE TABLE libri(id INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, titolo TEXT, autore TEXT, copertina TEXT, pagine INTEGER, pagineLette INTEGER, genere TEXT, recensione TEXT, descrizione TEXT, paroleChiave TEXT, ultimaModifica TEXT, dataAggiunta TEXT);',
        );
  }

  // Definizione della funzione per recuperare tutti i libri
  Future<List<Libro>> libri() async {
    final db = await database;

    // Query della tabella per tutti i libri
    final List<Map<String, Object?>> libriMaps = await db.query('libri');

    // Ogni elemento della lista è una mappa, convertiamo
    // ognuno di essi in un Libro; possiamo anche implementare un metodo
    // in Libro per farlo (es, Libro.fromMap(mappa))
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
            'descrizione': descrizione as String,
            'paroleChiave': paroleChiave as String,
            'ultimaModifica': ultimaModifica as String,
            'dataAggiunta': dataAggiunta as String,
          } in libriMaps)
        Libro(
            id: id,
            titolo: titolo,
            autore: autore,
            copertina: copertina,
            pagine: pagine,
            pagineLette: pagineLette,
            genere: genere,
            recensione: recensione,
            descrizione: descrizione,
            paroleChiave: paroleChiave,
            ultimaModifica: DateTime.parse(ultimaModifica),
            dataAggiunta: DateTime.parse(dataAggiunta)
        ),

    ];
  }

  Future<void> updateLibro(Libro libro) async {
    final db = await database;

    // Aggiorniamo il libro dato il suo id
    await db.update(
      'libri',
      libro.toMap(),
      // Usiamo l'id come chiave per dire
      // quale libro vogliamo aggiornare
      where: 'id = ?',
      // Passiamo qui l'id per evitare SQL injection
      whereArgs: [libro.id],
    );
  }

  Future<void> deleteLibro(int? id) async {
    final db = await database;

    // Cancella il libro dato l'id
    await db.delete(
      'libri',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
