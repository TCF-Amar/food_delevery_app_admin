import 'package:flutter/material.dart';
import 'package:foodie_admin/core/theme/theme_extension.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';

class AppPermissionHandler {
  AppPermissionHandler._();

  /// Check if a specific permission is granted.
  static Future<bool> isGranted(Permission permission) async {
    return await permission.isGranted;
  }

  /// Request a single permission and handle statuses.
  static Future<bool> requestPermission(
    Permission permission, {
    String? rationaleTitle,
    String? rationaleMessage,
  }) async {
    // 1. Check current status
    final status = await permission.status;

    if (status.isGranted) {
      return true;
    }

    // 2. Request permission
    final result = await permission.request();

    if (result.isGranted) {
      return true;
    }

    // 3. If permanently denied, show rationale to open settings
    if (result.isPermanentlyDenied) {
      _showPermanentlyDeniedDialog(
        title: rationaleTitle ?? 'Permission Required',
        message: rationaleMessage ??
            'This permission is required for the app to function properly. Please enable it in system settings.',
      );
    }

    return false;
  }

  /// Request multiple permissions at once.
  static Future<Map<Permission, PermissionStatus>> requestMultiple(
    List<Permission> permissions,
  ) async {
    return await permissions.request();
  }

  /// Specific helper for Camera permission
  static Future<bool> requestCamera({String? message}) async {
    return await requestPermission(
      Permission.camera,
      rationaleTitle: 'Camera Access Required',
      rationaleMessage: message ??
          'We need access to your camera to let you take photos of food items and upload your restaurant logo.',
    );
  }

  /// Specific helper for Photo Gallery/Storage permission
  static Future<bool> requestStorage({String? message}) async {
    // Check photos permission for iOS/Android 13+, and basic storage as fallback
    final Permission photoPermission = Permission.photos;
    final status = await photoPermission.status;

    if (status.isGranted) {
      return true;
    }

    final result = await photoPermission.request();
    if (result.isGranted) {
      return true;
    }

    // If photos is denied, fallback to check normal storage permission
    final Permission storagePermission = Permission.storage;
    final fallbackResult = await storagePermission.request();
    if (fallbackResult.isGranted) {
      return true;
    }

    if (result.isPermanentlyDenied || fallbackResult.isPermanentlyDenied) {
      _showPermanentlyDeniedDialog(
        title: 'Gallery Access Required',
        message: message ??
            'We need access to your photo library to select and upload your restaurant logo and food photos.',
      );
    }

    return false;
  }

  /// Specific helper for Location permission
  static Future<bool> requestLocation({String? message}) async {
    return await requestPermission(
      Permission.locationWhenInUse,
      rationaleTitle: 'Location Access Required',
      rationaleMessage: message ??
          'We need access to your location to set the restaurant coordinates accurately on the delivery map.',
    );
  }

  /// Specific helper for Notifications permission
  static Future<bool> requestNotifications({String? message}) async {
    return await requestPermission(
      Permission.notification,
      rationaleTitle: 'Notification Access Required',
      rationaleMessage: message ??
          'We need access to send you push notifications so you never miss a new incoming food order.',
    );
  }

  /// Dialog helper when a permission is permanently denied
  static void _showPermanentlyDeniedDialog({
    required String title,
    required String message,
  }) {
    final context = Get.context;
    final Color primaryColor =
        context != null ? context.colors.primary : const Color(0xFFB71C1C);

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.info_outline_rounded,
                color: Colors.orange, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
          ],
        ),
        content: Text(
          message,
          style: const TextStyle(fontSize: 14, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Get.back();
              openAppSettings();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: primaryColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Open Settings',
                style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
      barrierDismissible: false,
    );
  }
}
