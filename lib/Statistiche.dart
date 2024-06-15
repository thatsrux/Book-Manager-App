import 'package:flutter/material.dart';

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