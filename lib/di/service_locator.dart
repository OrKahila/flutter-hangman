import 'dart:math';

import 'package:get_it/get_it.dart';
import 'package:hangman/application/blocs/single_player/single_player_bloc.dart';

import '../application/blocs/two_players/two_player_bloc.dart';
import '../data/datasources/words_local_data_source.dart';
import '../data/repositories_impl/local_word_repository_impl.dart';
import '../domain/repositories/word_repository.dart';
import '../domain/services/hangman_rules_service.dart';

final getIt = GetIt.instance;

void configureDependencies() {
  getIt.registerLazySingleton<Random>(() => Random());
  getIt.registerLazySingleton<WordsLocalDataSource>(
    () => WordsLocalDataSource(),
  );
  getIt.registerLazySingleton<HangmanRulesService>(() => HangmanRulesService());
  getIt.registerLazySingleton<WordRepository>(
    () =>
        LocalWordRepositoryImpl(getIt<WordsLocalDataSource>(), getIt<Random>()),
  );
  getIt.registerFactory<SinglePlayerBloc>(
    () => SinglePlayerBloc(
      wordRepository: getIt<WordRepository>(),
      hangmanRulesService: getIt<HangmanRulesService>(),
    ),
  );
  getIt.registerFactory<TwoPlayerBloc>(
    () => TwoPlayerBloc(
      wordRepository: getIt<WordRepository>(),
      hangmanRulesService: getIt<HangmanRulesService>(),
    ),
  );
}
