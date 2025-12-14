import 'package:flutter/material.dart';

class IncorrectLetters extends StatelessWidget {
  const IncorrectLetters({super.key, required this.letters});

  final Set<String> letters;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Incorrect Letters',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 8),
        Text(
          (letters.toList()..sort((a, b) => a.compareTo(b)))
              .join(', ')
              .toUpperCase(),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
