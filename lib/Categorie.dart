import 'package:flutter/material.dart';

class Categorie extends StatelessWidget{
  final theme;
  const Categorie(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.all(8.0),
      child: SizedBox.expand(
        child: Center(
          child: Text(
            'Categories',
            style: theme.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}