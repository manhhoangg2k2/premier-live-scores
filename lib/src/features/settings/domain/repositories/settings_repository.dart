import 'package:premier_live_scores/src/core/result/result.dart';
import 'package:premier_live_scores/src/features/settings/domain/entities/user_preferences.dart';

abstract class SettingsRepository {
  Future<Result<UserPreferences>> loadPreferences();
  Future<Result<void>> savePreferences(UserPreferences preferences);
}
