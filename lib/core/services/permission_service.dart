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

    Permission permission;

    if (Platform.isAndroid) {
      // Android 13+ support: Request granular permissions
      // On older Android, these map to storage permission automatically
      final Map<Permission, PermissionStatus> statuses = await [
        Permission.photos,
        Permission.videos,
      ].request();

      final photosGranted = statuses[Permission.photos]?.isGranted ?? false;
      final videosGranted = statuses[Permission.videos]?.isGranted ?? false;

      debugPrint('Permissions - Photos: $photosGranted, Videos: $videosGranted');

      // We consider it granted if we have access to photos AND videos
      // (or if one implies the other on older Android)
      return photosGranted && videosGranted;
    } else {
      // iOS için photos permission
      permission = Permission.photos;

      debugPrint('Requesting permission: $permission');
      final status = await permission.request();
      debugPrint('Permission status: $status');
      debugPrint('Is granted: ${status.isGranted}');

      return status.isGranted;
    }
  }

  static Future<bool> checkGalleryPermission() async {
    if (Platform.isAndroid) {
      final photosStatus = await Permission.photos.status;
      final videosStatus = await Permission.videos.status;

      debugPrint('Current permission status - Photos: $photosStatus, Videos: $videosStatus');

      // On Android < 13, both map to storage, so they should match.
      // On Android 13+, we need both.
      return photosStatus.isGranted && videosStatus.isGranted;
    }

    // iOS
    final status = await Permission.photos.status;
    debugPrint('Current permission status: $status');
    debugPrint('Is granted: ${status.isGranted}');

    return status.isGranted;
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
