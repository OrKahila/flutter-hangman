import 'package:flutter/material.dart';

class ResetGameConfirmationDialog extends StatelessWidget {
  const ResetGameConfirmationDialog({
    super.key,
    required this.onReset,
    required this.onCancel,
  });

  final VoidCallback onReset;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        'Reset Match?',
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.headlineMedium?.copyWith(color: Colors.teal[800]!),
      ),
      content: Text(
        'This will reset all scores',
        textAlign: TextAlign.center,
        style: Theme.of(
          context,
        ).textTheme.bodyLarge?.copyWith(color: Colors.teal[800]),
      ),
      actionsAlignment: MainAxisAlignment.center,
      actions: [
        TextButton(
          onPressed: onCancel,
          child: Text(
            'Cancel',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.teal[800],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        TextButton(
          onPressed: onReset,
          child: Text(
            'Reset',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
              color: Colors.teal[800],
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }
}
