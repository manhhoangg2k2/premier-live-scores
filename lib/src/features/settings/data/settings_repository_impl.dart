import 'package:premier_live_scores/src/core/result/result.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';
import 'package:premier_live_scores/src/features/settings/domain/repositories/settings_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._prefs);

  final SharedPreferences _prefs;

  static const _refreshIntervalKey = 'refresh_interval_seconds';
  static const _timezoneKey = 'timezone';
  static const _localeCodeKey = 'locale_code';

  @override
  Future<Result<UserPreferences>> loadPreferences() async {
    final interval = _prefs.getInt(_refreshIntervalKey) ??
        UserPreferences.defaults.refreshIntervalSeconds;
    final timezone =
        _prefs.getString(_timezoneKey) ?? UserPreferences.defaults.timezone;
    final localeCode =
        _prefs.getString(_localeCodeKey) ?? UserPreferences.defaults.localeCode;
    final clampedInterval = interval.clamp(10, 120);
    return Success(
      UserPreferences(
        refreshIntervalSeconds: clampedInterval,
        timezone: timezone,
        localeCode: localeCode,
      ),
    );
  }

  @override
  Future<Result<void>> savePreferences(UserPreferences preferences) async {
    final normalized = preferences.copyWith(
      refreshIntervalSeconds: preferences.refreshIntervalSeconds.clamp(10, 120),
    );
    await _prefs.setInt(_refreshIntervalKey, normalized.refreshIntervalSeconds);
    await _prefs.setString(_timezoneKey, normalized.timezone);
    await _prefs.setString(_localeCodeKey, normalized.localeCode);
    return const Success<void>(null);
  }
}
