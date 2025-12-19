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
      // Android 13+ support via permission_handler
      // Requesting photos and videos handles both legacy (storage) and new permissions
      Map<Permission, PermissionStatus> statuses = await [
        Permission.photos,
        Permission.videos,
      ].request();

      final photosGranted = statuses[Permission.photos]?.isGranted ?? false;
      final videosGranted = statuses[Permission.videos]?.isGranted ?? false;
      // On Android < 13, requesting photos/videos might fallback to storage
      // or we might need to check storage explicitly if the library doesn't handle fallback perfectly
      // But typically for gallery apps, we want both.

      // Check if legacy storage is granted if photos/videos logic fails/returns denied
      // (This depends on permission_handler implementation, but checking all is safest)
      if (!photosGranted && !videosGranted) {
         final storageStatus = await Permission.storage.request();
         return storageStatus.isGranted;
      }

      return photosGranted || videosGranted;
    } else {
      // iOS için photos permission
      final status = await Permission.photos.request();
      debugPrint('Photos permission status: $status');
      return status.isGranted;
    }
  }

  static Future<bool> checkGalleryPermission() async {
    if (Platform.isAndroid) {
      final photosStatus = await Permission.photos.status;
      final videosStatus = await Permission.videos.status;

      if (photosStatus.isGranted || videosStatus.isGranted) {
        return true;
      }

      // Fallback check for legacy storage permission
      final storageStatus = await Permission.storage.status;
      return storageStatus.isGranted;
    } else {
      final status = await Permission.photos.status;
      return status.isGranted;
    }
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
