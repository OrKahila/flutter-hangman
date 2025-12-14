import 'package:flutter/material.dart';

import '../../domain/entities/hangman_game_state.dart';

class EndRoundDialog extends StatelessWidget {
  const EndRoundDialog({
    super.key,
    required this.gameStatus,
    required this.targetWord,
    required this.onNextRound,
    required this.onBackToMenu,
    required this.activePlayerName,
    required this.activePlayerScore,
  });

  final GameStatus gameStatus;
  final String targetWord;
  final VoidCallback onNextRound;
  final VoidCallback onBackToMenu;
  final String activePlayerName;
  final int activePlayerScore;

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
          gameStatus == GameStatus.won
              ? '$activePlayerName Won!'
              : '$activePlayerName Lost',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(color: Colors.teal[800]!),
        ),
        content: Text(
          gameStatus == GameStatus.won
              ? 'Congratulations! $activePlayerName guessed the word "${targetWord.toUpperCase()}" and now has a score of $activePlayerScore'
              : 'The correct word was "${targetWord.toUpperCase()}"',
          textAlign: TextAlign.center,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: Colors.teal[800]),
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          TextButton(
            onPressed: onNextRound,
            child: Text(
              'Next Round',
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
