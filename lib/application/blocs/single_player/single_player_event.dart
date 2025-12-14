abstract class SinglePlayerEvent {}

class StartNewGameEvent extends SinglePlayerEvent {
  final int maxAttempts;

  StartNewGameEvent({this.maxAttempts = 6});
}

class GuessLetterEvent extends SinglePlayerEvent {
  final String letter;

  GuessLetterEvent({required this.letter});
}
