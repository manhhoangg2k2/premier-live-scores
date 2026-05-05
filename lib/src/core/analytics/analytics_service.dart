abstract class AnalyticsService {
  Future<void> logEvent(String name,
      {Map<String, Object?> parameters = const {}});
}

class ConsoleAnalyticsService implements AnalyticsService {
  @override
  Future<void> logEvent(
    String name, {
    Map<String, Object?> parameters = const {},
  }) async {}
}
