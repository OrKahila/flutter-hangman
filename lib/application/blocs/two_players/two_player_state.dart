import 'package:hangman/domain/entities/hangman_game_state.dart';
import 'package:hangman/domain/entities/player.dart';

class TwoPlayerState {
  final Player player1;
  final Player player2;
  final String activePlayerId;
  final HangmanGameState? game;
  final bool isLoading;
  final String? errorMessage;
  final String maskedWord;
  final int roundNumber;
  final int maxAttempts;

  TwoPlayerState({
    required this.player1,
    required this.player2,
    required this.activePlayerId,
    this.game,
    this.isLoading = false,
    this.errorMessage,
    this.maskedWord = '',
    this.roundNumber = 0,
    this.maxAttempts = 6,
  });

  int get attemptsLeft {
    return maxAttempts - (game?.incorrectLetters.length ?? 0);
  }

  Player get activePlayer {
    return activePlayerId == player1.id ? player1 : player2;
  }

  Set<String> get tappedLetters {
    return (game?.correctLetters ?? {}).union(game?.incorrectLetters ?? {});
  }

  TwoPlayerState copyWith({
    Player? player1,
    Player? player2,
    String? activePlayerId,
    HangmanGameState? game,
    bool? isLoading,
    String? errorMessage,
    String? maskedWord,
    bool clearError = false,
    int? roundNumber,
    int? maxAttempts,
  }) {
    return TwoPlayerState(
      player1: player1 ?? this.player1,
      player2: player2 ?? this.player2,
      activePlayerId: activePlayerId ?? this.activePlayerId,
      game: game ?? this.game,
      isLoading: isLoading ?? this.isLoading,
      maskedWord: maskedWord ?? this.maskedWord,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      roundNumber: roundNumber ?? this.roundNumber,
      maxAttempts: maxAttempts ?? this.maxAttempts,
    );
  }
}
