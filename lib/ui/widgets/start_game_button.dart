import 'package:flutter/material.dart';

class StartGameButton extends StatelessWidget {
  const StartGameButton({
    super.key,
    required this.text,
    required this.onPressed,
  });

  final String text;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(fixedSize: const Size(250, 60)),
      onPressed: onPressed,
      child: Text(text, style: Theme.of(context).textTheme.titleLarge),
    );
  }
}
