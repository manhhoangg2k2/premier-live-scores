import 'dart:developer' as developer;

class AppLogger {
  const AppLogger();

  void info(String message) => developer.log(message, name: 'app.info');

  void warning(String message) => developer.log(message, name: 'app.warn');

  void error(String message) => developer.log(message, name: 'app.error');
}
