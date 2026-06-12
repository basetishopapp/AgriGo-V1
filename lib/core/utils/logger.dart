import 'package:logger/logger.dart';

class AppLogger {
  static final Logger _logger = Logger();

  static void info(String message) {
    _logger.i(message);
  }

  static void error(String message, [dynamic error, StackTrace? stack]) {
    _logger.e(message, error: error, stackTrace: stack);
  }

  static void debug(String message) {
    _logger.d(message);
  }

  static void fatal(String message, [dynamic error, StackTrace? stack]) {
    _logger.f(message, error: error, stackTrace: stack);
  }
}