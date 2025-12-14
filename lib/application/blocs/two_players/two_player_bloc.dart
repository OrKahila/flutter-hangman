import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import '../../../domain/entities/hangman_game_state.dart';
import '../../../domain/entities/player.dart';
import '../../../domain/repositories/word_repository.dart';
import '../../../domain/services/hangman_rules_service.dart';
import 'two_player_event.dart';
import 'two_player_state.dart';

class TwoPlayerBloc extends Bloc<TwoPlayerEvent, TwoPlayerState> {
  final WordRepository wordRepository;
  final HangmanRulesService hangmanRulesService;

  TwoPlayerBloc({
    required this.wordRepository,
    required this.hangmanRulesService,
  }) : super(
         TwoPlayerState(
           player1: Player(id: '1', name: '', score: 0),
           player2: Player(id: '2', name: '', score: 0),
           activePlayerId: '1',
         ),
       ) {
    on<StartMatchEvent>(_onStartMatch);
    on<GuessLetterEvent>(_onGuessLetter);
    on<NextRoundEvent>(_onNextRound);
  }

  Future<void> _onStartMatch(
    StartMatchEvent event,
    Emitter<TwoPlayerState> emit,
  ) async {
    emit(
      state.copyWith(
        isLoading: true,
        clearError: true,
        maskedWord: '',
        game: null,
      ),
    );

    // Initialize players
    final player1 = Player(id: '1', name: event.player1Name, score: 0);
    final player2 = Player(id: '2', name: event.player2Name, score: 0);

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
          player1: player1,
          player2: player2,
          activePlayerId: player1.id,
          roundNumber: 1,
          maxAttempts: event.maxAttempts,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to start a new game, Please try again.',
        ),
      );
      debugPrint(e.toString());
    }
  }

  void _onGuessLetter(GuessLetterEvent event, Emitter<TwoPlayerState> emit) {
    final currentGame = state.game;

    if (currentGame?.status != GameStatus.inProgress) {
      return;
    }

    if (state.isLoading) {
      return;
    }

    final updatedGame = hangmanRulesService.guessLetter(
      currentGame!,
      event.letter,
    );

    Player player1 = state.player1;
    Player player2 = state.player2;

    // update score if the game is won
    if (currentGame.status != updatedGame.status &&
        updatedGame.status == GameStatus.won) {
      if (state.activePlayerId == state.player1.id) {
        player1 = state.player1.copyWith(score: state.player1.score + 1);
      } else {
        player2 = state.player2.copyWith(score: state.player2.score + 1);
      }
    }

    emit(
      state.copyWith(
        game: updatedGame,
        clearError: true,
        player1: player1,
        player2: player2,
        maskedWord: hangmanRulesService.getMaskedWord(updatedGame),
      ),
    );
  }

  Future<void> _onNextRound(
    NextRoundEvent event,
    Emitter<TwoPlayerState> emit,
  ) async {
    if (state.isLoading) {
      return;
    }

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
        state.maxAttempts,
      );

      // Switch active player
      final nextPlayerId =
          state.activePlayerId == state.player1.id
              ? state.player2.id
              : state.player1.id;

      emit(
        state.copyWith(
          game: gameState,
          isLoading: false,
          maskedWord: hangmanRulesService.getMaskedWord(gameState),
          activePlayerId: nextPlayerId,
          roundNumber: state.roundNumber + 1,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to start the next round.',
        ),
      );
      debugPrint(e.toString());
    }
  }
}
