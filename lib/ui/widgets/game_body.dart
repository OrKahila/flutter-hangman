import 'package:flutter/material.dart';
import 'package:hangman/ui/widgets/hangman_visual.dart';

import 'incorrect_letters.dart';
import 'letters_pad.dart';

class GameBody extends StatelessWidget {
  const GameBody({
    super.key,
    required this.attemptsLeft,
    required this.maskedWord,
    required this.guessedLetters,
    required this.incorrectLetters,
    required this.tappedLetters,
    required this.onLetterSelected,
    required this.maxAttempts,
    this.header,
  });

  final int attemptsLeft;
  final int maxAttempts;
  final String maskedWord;
  final Set<String> guessedLetters;
  final Set<String> incorrectLetters;
  final Set<String> tappedLetters;
  final ValueChanged<String> onLetterSelected;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final isCompact = MediaQuery.sizeOf(context).height < 700;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const Spacer(),
        // optional header for two player mode
        if (header != null) header!,
        const SizedBox(height: 20),
        Expanded(
          child: HangmanVisual(
            step: incorrectLetters.length.clamp(0, maxAttempts).toInt(),
          ),
        ),
        // attempts left
        Text(
          'Attempts Left: $attemptsLeft',
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(height: 20),
        // masked word display
        Text(
          maskedWord.toUpperCase(),
          style: Theme.of(context).textTheme.headlineLarge,
        ),
        const SizedBox(height: 30),
        // incorrect letters
        IncorrectLetters(letters: incorrectLetters),
        const SizedBox(height: 10),
        // input for guessing a letter (A-Z pad)
        LettersPad(
          tappedLetters: tappedLetters,
          onLetterSelected: onLetterSelected,
          isCompact: isCompact,
        ),
      ],
    );
  }
}
