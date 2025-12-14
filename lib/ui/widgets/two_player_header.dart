import 'package:flutter/material.dart';

class TwoPlayerHeader extends StatelessWidget {
  const TwoPlayerHeader({
    super.key,
    required this.activePlayerName,
    required this.player1Name,
    required this.player2Name,
    required this.player1Score,
    required this.player2Score,
    required this.currentRound,
  });

  final String activePlayerName;
  final String player1Name;
  final String player2Name;
  final int player1Score;
  final int player2Score;
  final int currentRound;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Round $currentRound',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        Text(
          'Active Player: $activePlayerName',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Text(
              '$player1Name: $player1Score',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(
              '$player2Name: $player2Score',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ],
    );
  }
}
