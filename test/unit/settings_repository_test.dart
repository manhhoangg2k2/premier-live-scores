import 'package:flutter_test/flutter_test.dart';
import 'package:premier_live_scores/src/features/settings/data/settings_repository_impl.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('clamps invalid refresh interval on load', () async {
    SharedPreferences.setMockInitialValues({'refresh_interval_seconds': 999});
    final prefs = await SharedPreferences.getInstance();
    final repository = SettingsRepositoryImpl(prefs);

    final result = await repository.loadPreferences();
    final loaded = result.when(
      success: (data) => data,
      failure: (_) => UserPreferences.defaults,
    );

    expect(loaded.refreshIntervalSeconds, 120);
  });
}
