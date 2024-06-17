class Libro {
  final String nome;
  final String autore;
  final int pagine;
  final int pagine_lette;

  const Libro(
      {required this.nome,
      required this.autore,
      required this.pagine,
      required this.pagine_lette});

  // Converte un Utente in una Map; le chiavi sono le colonne
  // della tabella `utenti` nel database
  Map<String, Object?> toMap() {
    return {'nome': nome, 'autore': autore, 'pagine': pagine, 'pagine_lette': pagine_lette};
  }

  @override
  String toString() {
    return '{nome: $nome, autore: $nome, pagine: $pagine, pagine_lette: $pagine_lette}';
  }
}