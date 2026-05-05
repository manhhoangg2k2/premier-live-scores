import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:premier_live_scores/src/core/providers/core_providers.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';

class SettingsController extends AutoDisposeNotifier<UserPreferences> {
  @override
  UserPreferences build() {
    Future<void>(() async {
      final repository = ref.read(settingsRepositoryProvider);
      final loaded = await repository.loadPreferences();
      state = loaded.when(
        success: (data) => data,
        failure: (_) => UserPreferences.defaults,
      );
    });
    return UserPreferences.defaults;
  }

  Future<void> save({
    required int refreshIntervalSeconds,
    required String timezone,
    required String localeCode,
  }) async {
    final normalizedInterval = refreshIntervalSeconds.clamp(10, 120);
    final normalizedTimezone =
        timezone.isEmpty ? UserPreferences.defaults.timezone : timezone;
    final normalizedLocale = localeCode == 'vi' ? 'vi' : 'en';
    final updated = UserPreferences(
      refreshIntervalSeconds: normalizedInterval,
      timezone: normalizedTimezone,
      localeCode: normalizedLocale,
    );
    final result =
        await ref.read(settingsRepositoryProvider).savePreferences(updated);
    state = result.when(
      success: (_) => updated,
      failure: (_) => state,
    );
    ref.read(appLocaleProvider.notifier).state = Locale(updated.localeCode);
  }
}
