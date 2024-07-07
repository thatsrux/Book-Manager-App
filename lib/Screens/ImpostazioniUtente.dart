import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile/Services/database_helper.dart';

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
        title: const Text('Impostazioni Utente'),
      ),
      body: Column(
        children: [
          TextField(
            controller: _nomeUtenteController,
            decoration: const InputDecoration(labelText: 'Nome'),
          ),
          ElevatedButton(
            onPressed: _addProfilo,
            child: const Text('Conferma'),
          ),
          ElevatedButton(
            onPressed: DatabaseHelper.instance.resetDB,
            child: const Text('Reset Database'),
          ),
        ],
      ),
    );
}
}