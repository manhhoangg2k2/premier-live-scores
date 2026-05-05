class UserPreferences {
  const UserPreferences({
    required this.refreshIntervalSeconds,
    required this.timezone,
    required this.localeCode,
  });

  final int refreshIntervalSeconds;
  final String timezone;
  final String localeCode;

  static const UserPreferences defaults = UserPreferences(
    refreshIntervalSeconds: 30,
    timezone: 'UTC',
    localeCode: 'en',
  );

  UserPreferences copyWith({
    int? refreshIntervalSeconds,
    String? timezone,
    String? localeCode,
  }) {
    return UserPreferences(
      refreshIntervalSeconds:
          refreshIntervalSeconds ?? this.refreshIntervalSeconds,
      timezone: timezone ?? this.timezone,
      localeCode: localeCode ?? this.localeCode,
    );
  }
}
