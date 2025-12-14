import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hangman/di/service_locator.dart';
import 'package:hangman/ui/widgets/background.dart';
import 'package:hangman/ui/widgets/end_game_dialog.dart';

import '../../application/blocs/single_player/single_player_bloc.dart';
import '../../application/blocs/single_player/single_player_event.dart';
import '../../application/blocs/single_player/single_player_state.dart';
import '../../domain/entities/hangman_game_state.dart';
import '../widgets/game_body.dart';

class SinglePlayerGameScreen extends StatelessWidget {
  const SinglePlayerGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create:
          (context) =>
              getIt<SinglePlayerBloc>()..add(StartNewGameEvent(maxAttempts: 6)),
      child: Builder(
        builder: (context) {
          return BlocListener<SinglePlayerBloc, SinglePlayerState>(
            listenWhen:
                (prev, curr) =>
                    prev.game?.status != curr.game?.status && curr.game != null,
            listener: (context, state) {
              if (state.game == null) return;

              if (state.game!.status == GameStatus.won ||
                  state.game!.status == GameStatus.lost) {
                if (ModalRoute.of(context)?.isCurrent != true) return;
                // Show dialog for game over

                final bloc = context.read<SinglePlayerBloc>();

                showDialog(
                  context: context,
                  barrierDismissible: false,
                  builder: (context) {
                    return EndGameDialog(
                      gameStatus: state.game!.status,
                      targetWord: state.game!.targetWord,
                      onPlayAgain: () {
                        Navigator.of(context).pop();
                        // Start a new game
                        bloc.add(StartNewGameEvent(maxAttempts: 6));
                      },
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
                  'Single Player Hangman',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                actions: [
                  IconButton(
                    icon: const Icon(
                      Icons.refresh,
                      size: 24,
                      color: Colors.white,
                    ),

                    onPressed:
                        () => context.read<SinglePlayerBloc>().add(
                          StartNewGameEvent(),
                        ),
                  ),
                ],
              ),
              body: Stack(
                alignment: Alignment.center,
                children: [
                  const GlossyBackground(),
                  BlocBuilder<SinglePlayerBloc, SinglePlayerState>(
                    builder: (context, state) {
                      // Check for error message and display it
                      if (state.errorMessage != null) {
                        return Center(child: Text(state.errorMessage!));
                      }

                      // Check if the game is loading
                      if (state.isLoading) {
                        return const Center(child: CircularProgressIndicator());
                      }

                      // Check if the game state is still null
                      if (state.game == null) {
                        return const Center(child: Text('Starting game...'));
                      }

                      // Game UI
                      return GameBody(
                        maxAttempts: state.game!.maxAttempts,
                        attemptsLeft: state.attemptsLeft,
                        maskedWord: state.maskedWord,
                        guessedLetters: state.game!.correctLetters,
                        incorrectLetters: state.game!.incorrectLetters,
                        tappedLetters: state.tappedLetters,
                        onLetterSelected: (letter) {
                          context.read<SinglePlayerBloc>().add(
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
