import 'package:flutter/material.dart';
import '../DataModel/libro.dart';

class InfoLibro extends StatefulWidget {
  const InfoLibro({super.key, required this.libro});

  final Libro libro;

  @override
  State<InfoLibro> createState() => _InfoLibroState();
}

class _InfoLibroState extends State<InfoLibro> {
  final TextEditingController _recensioneController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informazioni Libro'),
      ),
      body: Column(
        children: [
          Text(
            "Titolo: ${widget.libro.titolo}",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          Text(
            "Autore: ${widget.libro.autore}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          Text(
            "Pagine: ${widget.libro.pagine}",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          TextField(
            controller: TextEditingController(text: "${widget.libro.pagineLette}"),
            decoration: const InputDecoration(labelText: 'Pagine Lette'),
          ),
          TextField(
            controller: _recensioneController,
            decoration: const InputDecoration(labelText: 'Recensione'),
          ),
        ],
      ),
    );
  }
}
