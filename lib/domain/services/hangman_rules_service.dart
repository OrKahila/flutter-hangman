import '../entities/hangman_game_state.dart';

class HangmanRulesService {
  static final regex = RegExp(r'^[a-z]$');

  HangmanGameState startNewRound(String targetWord, int maxAttempts) {
    // Implementation for starting a new round
    return HangmanGameState(
      targetWord: getNormalizedWord(targetWord),
      maxAttempts: maxAttempts,
      status: GameStatus.inProgress,
      correctLetters: {},
      incorrectLetters: {},
    );
  }

  HangmanGameState guessLetter(HangmanGameState currentState, String letter) {
    // Make sure the game is still in progress
    if (currentState.status != GameStatus.inProgress) {
      return currentState; // No state change if game is over
    }

    final normalizedLetter = getNormalizedLetter(letter);

    // Check if letter already guessed
    if (currentState.correctLetters.contains(normalizedLetter) ||
        currentState.incorrectLetters.contains(normalizedLetter)) {
      return currentState; // No state change if letter already guessed
    }

    if (currentState.targetWord.contains(normalizedLetter)) {
      final updatedCorrectLetters = Set<String>.from(
        currentState.correctLetters,
      )..add(normalizedLetter);

      // Make sure not to compare with non-alphabetic characters in the target word
      final allLettersGuessed =
          currentState.targetWord
              .split('')
              .where((char) => regex.hasMatch(char))
              .toSet()
              .difference(updatedCorrectLetters)
              .isEmpty;

      return currentState.copyWith(
        correctLetters: updatedCorrectLetters,
        status: allLettersGuessed ? GameStatus.won : currentState.status,
      );
    } else {
      final updatedIncorrectLetters = Set<String>.from(
        currentState.incorrectLetters,
      )..add(normalizedLetter);

      return currentState.copyWith(
        incorrectLetters: updatedIncorrectLetters,
        status:
            currentState.maxAttempts - updatedIncorrectLetters.length <= 0
                ? GameStatus.lost
                : currentState.status,
      );
    }
  }

  String getMaskedWord(HangmanGameState state) {
    return state.targetWord
        .split('')
        .map((letter) {
          // In case the word contains spaces or non-alphabetic characters, reveal them
          if (!regex.hasMatch(letter)) {
            return letter;
          }

          return state.correctLetters.contains(letter) ? letter : '_';
        })
        .join(' ');
  }

  String getNormalizedLetter(String letter) {
    return letter.toLowerCase().trim();
  }

  String getNormalizedWord(String word) {
    return word.toLowerCase().trim();
  }
}
