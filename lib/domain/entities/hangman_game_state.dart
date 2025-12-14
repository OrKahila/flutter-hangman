enum GameStatus { inProgress, won, lost }

enum GameMode { singlePlayer, twoPlayers }

class HangmanGameState {
  final String targetWord;
  final int maxAttempts;
  final GameStatus status;
  final Set<String> correctLetters;
  final Set<String> incorrectLetters;

  HangmanGameState({
    required this.targetWord,
    required this.maxAttempts,
    required this.status,
    required this.correctLetters,
    required this.incorrectLetters,
  });

  // copyWith method
  HangmanGameState copyWith({
    String? targetWord,
    int? maxAttempts,
    GameStatus? status,
    Set<String>? correctLetters,
    Set<String>? incorrectLetters,
  }) {
    return HangmanGameState(
      targetWord: targetWord ?? this.targetWord,
      maxAttempts: maxAttempts ?? this.maxAttempts,
      status: status ?? this.status,
      correctLetters: correctLetters ?? this.correctLetters,
      incorrectLetters: incorrectLetters ?? this.incorrectLetters,
    );
  }
}
