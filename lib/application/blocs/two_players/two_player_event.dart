abstract class TwoPlayerEvent {}

class StartMatchEvent extends TwoPlayerEvent {
  final int maxAttempts;
  final String player1Name;
  final String player2Name;

  StartMatchEvent({
    this.maxAttempts = 6,
    required this.player1Name,
    required this.player2Name,
  });
}

class GuessLetterEvent extends TwoPlayerEvent {
  final String letter;

  GuessLetterEvent({required this.letter});
}

class NextRoundEvent extends TwoPlayerEvent {}
