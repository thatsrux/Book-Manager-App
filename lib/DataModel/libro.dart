class Libro {
  final int? id;
  final String titolo;
  final String autore;
  final String? copertina;
  final int pagine;
  final int? pagineLette;
  final String? genere;
  final String? recensione;
  final String? paroleChiave;
  final DateTime? ultimaModifica;

  const Libro(
      {this.id,
      required this.titolo,
      required this.autore,
      this.copertina,
      required this.pagine,
      this.pagineLette,
      this.genere,
      this.recensione,
      this.paroleChiave,
      this.ultimaModifica});

  // Converte un Libro in una Map; le chiavi sono le colonne
  // della tabella `libri` nel database
  Map<String, Object?> toMap() {
    return {
      'id': id,
      'titolo': titolo,
      'autore': autore,
      'copertina': copertina,
      'pagine': pagine,
      'pagineLette': pagineLette,
      'genere': genere,
      'recensione': recensione,
      'paroleChiave': paroleChiave,
      'ultimaModifica': ultimaModifica!.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'Libro{id: $id, titolo: $titolo, autore: $autore, copertina: $copertina, pagine: $pagine, pagineLette: $pagineLette, genere: $genere, recensione: $recensione, paroleChiave: $paroleChiave, ultimaModifica: $ultimaModifica}';
  }
}
