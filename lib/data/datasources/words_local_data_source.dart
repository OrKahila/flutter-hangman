import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class WordsLocalDataSource {
  // Fallback list of words in case loading from assets fails
  final List<String> fallbackListOfWords = [
    'apple',
    'banana',
    'cherry',
    'date',
    'fig',
    'grape',
  ];

  final List<String> _words = [];

  List<String> get words => _words;

  bool _isLoaded = false;

  Future<void> loadWords() async {
    if (_isLoaded) return;

    try {
      // Loading words from a local asset file
      final fileContents = await rootBundle.loadString('assets/words.txt');

      _words.clear();
      _words.addAll(
        fileContents
            .split('\n')
            .map((word) => word.trim().toLowerCase())
            .where((word) => word.isNotEmpty),
      );

      _isLoaded = true;
    } catch (e) {
      // print the error but continue using the fallback list
      debugPrint('Error loading words from assets: $e');
    }
    return;
  }

  Future<String> getRandomWord(Random random) async {
    if (!_isLoaded) {
      await loadWords();
    }

    if (_words.isEmpty) {
      int randomNumber = random.nextInt(fallbackListOfWords.length);
      return fallbackListOfWords[randomNumber];
    } else {
      int randomNumber = random.nextInt(_words.length);
      return _words[randomNumber];
    }
  }
}
