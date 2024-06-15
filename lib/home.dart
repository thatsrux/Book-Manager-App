import 'package:flutter/material.dart';

class Home extends StatelessWidget{
  final theme;
  const Home(this.theme, {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      shadowColor: Colors.transparent,
      margin: const EdgeInsets.all(8.0),
      child: SizedBox.expand(
        child: Center(
          child: Text(
            'Napoli',
            style: theme.textTheme.titleLarge,
          ),
        ),
      ),
    );
  }
}