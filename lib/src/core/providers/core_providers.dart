import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:premier_live_scores/src/core/analytics/analytics_service.dart';
import 'package:premier_live_scores/src/core/logging/app_logger.dart';
import 'package:premier_live_scores/src/core/network/api_client.dart';
import 'package:premier_live_scores/src/features/live_scores/data/datasources/live_scores_remote_data_source.dart';
import 'package:premier_live_scores/src/features/live_scores/data/live_scores_repository_impl.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/repositories/live_scores_repository.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/usecases/get_live_matches.dart';
import 'package:premier_live_scores/src/features/live_scores/domain/usecases/get_match_detail.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_controller.dart';
import 'package:premier_live_scores/src/features/live_scores/presentation/live_scores_state.dart';
import 'package:premier_live_scores/src/features/settings/data/settings_repository_impl.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';
import 'package:premier_live_scores/src/features/settings/domain/repositories/settings_repository.dart';
import 'package:premier_live_scores/src/features/settings/presentation/settings_controller.dart';
import 'package:premier_live_scores/src/routing/app_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('SharedPreferences not initialized');
});

final apiClientProvider = Provider<ApiClient>((ref) => ApiClient());
final loggerProvider = Provider<AppLogger>((ref) => const AppLogger());
final analyticsProvider =
    Provider<AnalyticsService>((ref) => ConsoleAnalyticsService());
final appLocaleProvider = StateProvider<Locale>((ref) => const Locale('en'));

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepositoryImpl(ref.watch(sharedPreferencesProvider)),
);

final settingsControllerProvider =
    AutoDisposeNotifierProvider<SettingsController, UserPreferences>(
  SettingsController.new,
);

final userPreferencesProvider = settingsControllerProvider;

final liveScoresRemoteDataSourceProvider = Provider<LiveScoresRemoteDataSource>(
  (ref) => LiveScoresRemoteDataSource(ref.watch(apiClientProvider)),
);

final liveScoresRepositoryProvider = Provider<LiveScoresRepository>(
  (ref) =>
      LiveScoresRepositoryImpl(ref.watch(liveScoresRemoteDataSourceProvider)),
);

final getLiveMatchesProvider = Provider<GetLiveMatches>(
  (ref) => GetLiveMatches(ref.watch(liveScoresRepositoryProvider)),
);

final getMatchDetailProvider = Provider<GetMatchDetail>(
  (ref) => GetMatchDetail(ref.watch(liveScoresRepositoryProvider)),
);

final liveScoresControllerProvider =
    NotifierProvider.autoDispose<LiveScoresController, LiveScoresState>(
  LiveScoresController.new,
);

final matchDetailProvider =
    FutureProvider.family.autoDispose((ref, int matchId) async {
  final result = await ref.watch(getMatchDetailProvider)(matchId);
  return result.when(
    success: (data) => data,
    failure: (message) => throw Exception(message),
  );
});

final appRouterProvider = Provider<GoRouter>((ref) => AppRouter.create(ref));
