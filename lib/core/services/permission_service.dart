import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'dart:io';

class PermissionService {
  static Future<bool> requestGalleryPermission() async {
    // Önce mevcut izin durumunu kontrol et
    final hasPermission = await checkGalleryPermission();
    if (hasPermission) {
      debugPrint('Permission already granted, no need to request again');
      return true;
    }

    if (Platform.isAndroid) {
      // Android 13+ support: Request granular permissions
      // On older Android, these map to READ_EXTERNAL_STORAGE automatically
      final statuses = await [
        Permission.photos,
        Permission.videos,
      ].request();

      // Check if either is granted.
      // Ideally we want both, but if user grants one, we can show partial content.
      // However, for simplicity and app stability, we return true if at least photos are granted
      // or if both are granted.
      final photosGranted = statuses[Permission.photos]?.isGranted ?? false;
      final videosGranted = statuses[Permission.videos]?.isGranted ?? false;

      return photosGranted || videosGranted;
    } else {
      // iOS için photos permission
      final permission = Permission.photos;
      final status = await permission.request();
      return status.isGranted;
    }
  }

  static Future<bool> checkGalleryPermission() async {
    if (Platform.isAndroid) {
      // Check both permissions
      final photosStatus = await Permission.photos.status;
      final videosStatus = await Permission.videos.status;

      // On Android < 13, both map to STORAGE, so if one is granted, the other is likely granted too.
      // On Android 13+, they are separate.
      return photosStatus.isGranted || videosStatus.isGranted;
    } else {
      final permission = Permission.photos;
      final status = await permission.status;
      return status.isGranted;
    }
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
