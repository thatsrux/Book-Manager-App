import 'package:flutter/material.dart';

class Cerca extends StatelessWidget{
  final theme;
  const Cerca(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.all(8.0),
      child: SizedBox.expand(
        child: Center(
          child: Text(
            'Cerca',
            style: theme.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}