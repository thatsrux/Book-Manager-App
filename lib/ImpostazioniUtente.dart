import 'package:flutter/material.dart';
import 'database_helper.dart';

class ImpostazioniUtente extends StatefulWidget {
  const ImpostazioniUtente({super.key});

  @override
  State<ImpostazioniUtente> createState() => _ProfiloState();
}

class _ProfiloState extends State<ImpostazioniUtente> {
  final TextEditingController _nomeUtenteController = TextEditingController();

  Future<void> _addProfilo() async {
    final nomeUtente = _nomeUtenteController.text;
        
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Impostazioni Utente'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nomeUtenteController,
            decoration: InputDecoration(labelText: 'Nome'),
          ),
          ElevatedButton(
            onPressed: _addProfilo,
            child: Text('Conferma'),
          ),
        ],
      ),
    );
}
}