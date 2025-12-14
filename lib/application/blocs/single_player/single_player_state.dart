import 'package:hangman/domain/entities/hangman_game_state.dart';

class SinglePlayerState {
  final HangmanGameState? game;
  final bool isLoading;
  final String? errorMessage;
  final String maskedWord;

  SinglePlayerState({
    this.game,
    this.isLoading = false,
    this.errorMessage,
    this.maskedWord = '',
  });

  int get attemptsLeft {
    if (game == null) return 0;
    return game!.maxAttempts - game!.incorrectLetters.length;
  }

  Set<String> get tappedLetters {
    if (game == null) return {};
    return game!.correctLetters.union(game!.incorrectLetters);
  }

  SinglePlayerState copyWith({
    HangmanGameState? game,
    bool? isLoading,
    String? errorMessage,
    String? maskedWord,
    bool clearError = false,
  }) {
    return SinglePlayerState(
      game: game ?? this.game,
      isLoading: isLoading ?? this.isLoading,
      maskedWord: maskedWord ?? this.maskedWord,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
