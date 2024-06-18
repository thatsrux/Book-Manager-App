import 'package:flutter/material.dart';
import 'libro.dart';
import 'database_helper.dart';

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
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          Text(
            "Pagine: ${widget.libro.pagine}",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 25),
          ),
          TextField(
            controller: TextEditingController(text: "${widget.libro.pagineLette}"),
            decoration: InputDecoration(labelText: 'Pagine Lette'),
          ),
          TextField(
            controller: _recensioneController,
            decoration: InputDecoration(labelText: 'Recensione'),
          ),
        ],
      ),
    );
  }
}
