import 'package:flutter/material.dart';

import '../../domain/entities/hangman_game_state.dart';

class EndGameDialog extends StatelessWidget {
  const EndGameDialog({
    super.key,
    required this.gameStatus,
    required this.targetWord,
    required this.onPlayAgain,
    required this.onBackToMenu,
  });

  final GameStatus gameStatus;
  final String targetWord;
  final VoidCallback onPlayAgain;
  final VoidCallback onBackToMenu;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 20.0,
          vertical: 24.0,
        ),
        title: Text(
          gameStatus == GameStatus.won ? 'Winner!' : 'Game Over',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(color: Colors.teal[800]!),
        ),
        content: Text(
          gameStatus == GameStatus.won
              ? 'Congratulations! You guessed the word "${targetWord.toUpperCase()}"'
              : 'The correct word was "${targetWord.toUpperCase()}"',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: Colors.teal[800]),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: onPlayAgain,
            child: Text(
              'Play Again',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.teal[800],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: onBackToMenu,
            child: Text(
              'Back to Menu',
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                color: Colors.teal[800],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
