import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppSnackBar {
  AppSnackBar._();

  static void success(String message, {String? title}) {
    _show(
      message: message,
      title: title,
      backgroundColor: const Color(0xFF2E7D32), // Darker green for accessibility
      icon: Icons.check_circle_outline_rounded,
    );
  }

  static void error(String message, {String? title}) {
    _show(
      message: message,
      title: title,
      backgroundColor: const Color(0xFFC62828), // Darker red for accessibility
      icon: Icons.error_outline_rounded,
    );
  }

  static void warning(String message, {String? title}) {
    _show(
      message: message,
      title: title,
      backgroundColor: const Color(0xFFEF6C00), // Darker orange
      icon: Icons.warning_amber_rounded,
    );
  }

  static void info(String message, {String? title}) {
    _show(
      message: message,
      title: title,
      backgroundColor: const Color(0xFF1565C0), // Darker blue
      icon: Icons.info_outline_rounded,
    );
  }

  static void _show({
    required String message,
    String? title,
    required Color backgroundColor,
    required IconData icon,
  }) {
    final context = Get.context;
    if (context == null) return;

    // Dismiss any active snackbar immediately to prevent layout overlap/waiting
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null && title.isNotEmpty)
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  Text(
                    message,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: backgroundColor,
        elevation: 3,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: const EdgeInsets.all(16),
        duration: const Duration(seconds: 3),
      ),
    );
  }
}
