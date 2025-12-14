import 'dart:math';

import 'package:hangman/data/datasources/words_local_data_source.dart';
import 'package:hangman/domain/repositories/word_repository.dart';

class LocalWordRepositoryImpl implements WordRepository {
  final WordsLocalDataSource _wordsDataSource;
  final Random random;

  LocalWordRepositoryImpl(this._wordsDataSource, this.random);

  @override
  Future<String> fetchRandomWord() async {
    // Implementation to fetch a random word from the local data source.
    return await _wordsDataSource.getRandomWord(random);
  }
}
