import 'package:flutter_test/flutter_test.dart';
import 'package:premier_live_scores/src/features/settings/data/settings_repository_impl.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('saves and reloads user preferences', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final repository = SettingsRepositoryImpl(prefs);

    await repository.savePreferences(
      const UserPreferences(
        refreshIntervalSeconds: 40,
        timezone: 'UTC',
        localeCode: 'vi',
      ),
    );
    final reloaded = await repository.loadPreferences();

    expect(
      reloaded.when(
        success: (data) => data.localeCode,
        failure: (_) => 'en',
      ),
      'vi',
    );
  });
}
