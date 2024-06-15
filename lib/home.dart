import 'package:flutter/material.dart';

Card func(theme) {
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