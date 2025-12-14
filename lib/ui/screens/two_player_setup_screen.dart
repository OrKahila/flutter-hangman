import 'package:flutter/material.dart';
import 'package:hangman/animations/fade_transition.dart';
import 'package:hangman/ui/widgets/background.dart';
import 'package:hangman/ui/widgets/name_field.dart';

import 'two_player_game_screen.dart';

class TwoPlayerSetupScreen extends StatefulWidget {
  const TwoPlayerSetupScreen({super.key});

  @override
  State<TwoPlayerSetupScreen> createState() => _TwoPlayerSetupScreenState();
}

class _TwoPlayerSetupScreenState extends State<TwoPlayerSetupScreen> {
  final TextEditingController _player1Controller = TextEditingController();
  final TextEditingController _player2Controller = TextEditingController();

  @override
  void dispose() {
    _player1Controller.dispose();
    _player2Controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          'Two Player Setup',
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
      body: Stack(
        alignment: Alignment.center,
        children: [
          const GlossyBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  NameField(
                    controller: _player1Controller,
                    labelText: 'Player 1 Name',
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: 20),
                  NameField(
                    controller: _player2Controller,
                    labelText: 'Player 2 Name',
                    textInputAction: TextInputAction.done,
                  ),

                  const SizedBox(height: 40),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize: const Size(250, 60),

                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 12,
                      ),
                    ),
                    onPressed: () {
                      // Start the two player game with the provided names
                      final player1Name =
                          _player1Controller.text.trim().isEmpty
                              ? 'Player 1'
                              : _player1Controller.text.trim();
                      final player2Name =
                          _player2Controller.text.trim().isEmpty
                              ? 'Player 2'
                              : _player2Controller.text.trim();

                      // Navigate to the two player game screen
                      Navigator.of(context).push(
                        FadeTransiton(
                          TwoPlayerGameScreen(
                            player1Name: player1Name,
                            player2Name: player2Name,
                          ),
                          300,
                        ),
                      );
                    },
                    child: Text(
                      'Start Game',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
