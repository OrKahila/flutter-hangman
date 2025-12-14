import 'package:flutter/material.dart';

class LettersPad extends StatelessWidget {
  const LettersPad({
    super.key,
    required this.onLetterSelected,
    required this.tappedLetters,
    required this.isCompact,
  });

  final ValueChanged<String> onLetterSelected;
  final Set<String> tappedLetters;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final buttonSize = isCompact ? 45.0 : 55.0;
    final spacing = isCompact ? 6.0 : 8.0;
    final fontSize = isCompact ? 14.0 : 18.0;

    return Center(
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: spacing,
          runSpacing: spacing,
          children: List.generate(26, (index) {
            final letter = String.fromCharCode(65 + index);
            final isGuessed = tappedLetters.contains(letter.toLowerCase());
            return SizedBox(
              width: buttonSize,
              height: buttonSize,
              child: ElevatedButton(
                onPressed:
                    isGuessed
                        ? null
                        : () => onLetterSelected(letter.toLowerCase()),
                style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                child: Text(
                  letter,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: fontSize,
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
