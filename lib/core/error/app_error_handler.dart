import 'package:flutter/foundation.dart';
import 'package:foodie_admin/core/error/app_failure.dart';
import 'package:foodie_admin/core/error/error_mapper.dart';
import 'package:foodie_admin/core/utils/app_snackbar.dart';

class AppErrorHandler {
  AppErrorHandler._();

  static void showFailure({
    required AppFailure failure,
    String title = 'Error',
  }) {
    debugPrint('$title: ${failure.message}');
    AppSnackBar.error(
      failure.message,
      title: title,
    );
  }

  static void showError({
    required Object error,
    String title = 'Error',
    StackTrace? stackTrace,
  }) {
    if (stackTrace != null) {
      debugPrintStack(stackTrace: stackTrace);
    }

    showFailure(
      title: title,
      failure: ErrorMapper.toFailure(error),
    );
  }
}
