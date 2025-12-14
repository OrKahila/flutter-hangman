import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../domain/repositories/word_repository.dart';
import '../../../domain/services/hangman_rules_service.dart';
import 'single_player_event.dart';
import 'single_player_state.dart';

class SinglePlayerBloc extends Bloc<SinglePlayerEvent, SinglePlayerState> {
  final WordRepository wordRepository;
  final HangmanRulesService hangmanRulesService;

  SinglePlayerBloc({
    required this.wordRepository,
    required this.hangmanRulesService,
  }) : super(SinglePlayerState()) {
    on<StartNewGameEvent>(_onStartNewGame);
    on<GuessLetterEvent>(_onGuessLetter);
  }

  Future<void> _onStartNewGame(
    StartNewGameEvent event,
    Emitter<SinglePlayerState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        clearError: true,
        maskedWord: '',
        game: null,
      ),
    );
    try {
      final word = await wordRepository.fetchRandomWord();
      final gameState = hangmanRulesService.startNewRound(
        word,
        event.maxAttempts,
      );
      emit(
        state.copyWith(
          game: gameState,
          isLoading: false,
          maskedWord: hangmanRulesService.getMaskedWord(gameState),
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to start a new game.',
        ),
      );
      debugPrint(e.toString());
    }
  }

  void _onGuessLetter(GuessLetterEvent event, Emitter<SinglePlayerState> emit) {
    final currentGame = state.game;

    if (state.isLoading) {
      return;
    }

    if (currentGame == null) {
      return;
    }

    final updatedGame = hangmanRulesService.guessLetter(
      currentGame,
      event.letter,
    );

    emit(
      state.copyWith(
        game: updatedGame,
        clearError: true,
        maskedWord: hangmanRulesService.getMaskedWord(updatedGame),
      ),
    );
  }
}
