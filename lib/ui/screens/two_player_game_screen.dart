import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman/di/service_locator.dart';
import 'package:hangman/ui/widgets/end_round_dialog.dart';
import 'package:hangman/ui/widgets/two_player_header.dart';

import '../../application/blocs/two_players/two_player_bloc.dart';
import '../../application/blocs/two_players/two_player_event.dart';
import '../../application/blocs/two_players/two_player_state.dart';
import '../../domain/entities/hangman_game_state.dart';
import '../widgets/background.dart';
import '../widgets/game_body.dart';
import '../widgets/reset_game_confirmation_dialog.dart';

class TwoPlayerGameScreen extends StatelessWidget {
  const TwoPlayerGameScreen({
    super.key,
    required this.player1Name,
    required this.player2Name,
  });

  final String player1Name;
  final String player2Name;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              getIt<TwoPlayerBloc>()..add(
                StartMatchEvent(
                  player1Name: player1Name,
                  player2Name: player2Name,
                  maxAttempts: 6,
                ),
              ),
      child: Builder(
        builder: (context) {
          return BlocListener<TwoPlayerBloc, TwoPlayerState>(
            listenWhen:
                (prev, curr) =>
                    prev.game?.status != curr.game?.status &&
                    (curr.game?.status == GameStatus.won ||
                        curr.game?.status == GameStatus.lost),
            listener: (context, state) {
              if (state.game == null) return;

              if (state.game!.status == GameStatus.won ||
                  state.game!.status == GameStatus.lost) {
                if (ModalRoute.of(context)?.isCurrent != true) return;

                final bloc = context.read<TwoPlayerBloc>();
                // Show dialog for game over
                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return EndRoundDialog(
                      gameStatus: state.game!.status,
                      targetWord: state.game!.targetWord,
                      onNextRound: () {
                        Navigator.of(context).pop();
                        // Move to next round
                        bloc.add(NextRoundEvent());
                      },
                      activePlayerName: state.activePlayer.name,
                      activePlayerScore: state.activePlayer.score,
                      onBackToMenu: () {
                        Navigator.of(
                          context,
                        ).popUntil((route) => route.isFirst);
                      },
                    );
                  },
                );
              }
            },
            child: Scaffold(
              extendBodyBehindAppBar: true,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                title: Text(
                  'Two Player Hangman',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.refresh, size: 25),

                    onPressed: () {
                      final bloc = context.read<TwoPlayerBloc>();

                      showDialog(
                        context: context,
                        builder:
                            (context) => ResetGameConfirmationDialog(
                              onReset: () {
                                Navigator.of(context).pop();
                                bloc.add(
                                  StartMatchEvent(
                                    player1Name: player1Name,
                                    player2Name: player2Name,
                                    maxAttempts: 6,
                                  ),
                                );
                              },
                              onCancel: () {
                                Navigator.of(context).pop();
                              },
                            ),
                      );
                    },
                  ),
                ],
              ),
              body: Stack(
                alignment: Alignment.center,
                children: [
                  const GlossyBackground(),
                  BlocBuilder<TwoPlayerBloc, TwoPlayerState>(
                    builder: (context, state) {
                      // Check for error message and display it
                      if (state.errorMessage != null) {
                        return Center(child: Text(state.errorMessage!));
                      }

                      // Check if the game is loading
                      if (state.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      // Check if the game state is null
                      if (state.game == null) {
                        return const Center(child: Text('Starting game...'));
                      }

                      // Game UI
                      return GameBody(
                        header: TwoPlayerHeader(
                          player1Name: state.player1.name,
                          player1Score: state.player1.score,
                          player2Name: state.player2.name,
                          player2Score: state.player2.score,
                          activePlayerName: state.activePlayer.name,
                          currentRound: state.roundNumber,
                        ),
                        maxAttempts: state.maxAttempts,
                        attemptsLeft: state.attemptsLeft,
                        maskedWord: state.maskedWord,
                        guessedLetters: state.game!.correctLetters,
                        incorrectLetters: state.game!.incorrectLetters,
                        tappedLetters: state.tappedLetters,
                        onLetterSelected: (letter) {
                          context.read<TwoPlayerBloc>().add(
                            GuessLetterEvent(letter: letter),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
