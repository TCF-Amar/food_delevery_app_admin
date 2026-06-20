import 'package:logger/logger.dart';

class AppLogger {
  AppLogger._();

  static void d(String message, {String? tag}) {
    Logger().d(message);
  }

  static void e(String message, {String? tag}) {
    Logger().e(message);
  }

  static void i(String message, {String? tag}) {
    Logger().i(message);
  }

  static void w(String message, {String? tag}) {
    Logger().w(message);
  }

  static void t(String message, {String? tag}) {
    Logger().t(message);
  }

  static void f(String message, {String? tag}) {
    Logger().f(message);
  }
}
