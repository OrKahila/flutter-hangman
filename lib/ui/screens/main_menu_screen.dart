import 'package:flutter/material.dart';
import 'package:hangman/animations/fade_transition.dart';
import 'package:hangman/ui/screens/single_player_game_screen.dart';
import 'package:hangman/ui/widgets/background.dart';
import 'package:hangman/ui/widgets/start_game_button.dart';

import 'two_player_setup_screen.dart';

class MainMenuScreen extends StatelessWidget {
  const MainMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      body: Stack(
        alignment: Alignment.center,
        children: [
          const GlossyBackground(),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Welcome to Hangman!',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 40),
                Image.asset(
                  'assets/images/hangman.png',
                  width: 200,
                  height: 200,
                ),
                const SizedBox(height: 40),
                StartGameButton(
                  text: 'Start Game',
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(FadeTransiton(SinglePlayerGameScreen(), 300));
                  },
                ),
                const SizedBox(height: 20),
                StartGameButton(
                  text: '2 Players',
                  onPressed: () {
                    Navigator.of(
                      context,
                    ).push(FadeTransiton(const TwoPlayerSetupScreen(), 300));
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
