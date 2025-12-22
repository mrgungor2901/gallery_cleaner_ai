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
      // Android 13+ support: Request storage (legacy) and media permissions (new)
      final statuses = await [
        Permission.storage,
        Permission.photos,
        Permission.videos,
      ].request();

      debugPrint('Permission statuses: $statuses');

      final storage = statuses[Permission.storage] ?? PermissionStatus.denied;
      final photos = statuses[Permission.photos] ?? PermissionStatus.denied;
      final videos = statuses[Permission.videos] ?? PermissionStatus.denied;

      // Check if any relevant permission is granted or limited
      if (_isApproved(storage) || _isApproved(photos) || _isApproved(videos)) {
        return true;
      }

      return false;
    } else {
      // iOS için photos permission
      debugPrint('Requesting permission: ${Permission.photos}');
      final status = await Permission.photos.request();
      debugPrint('Permission status: $status');
      return _isApproved(status);
    }
  }

  static Future<bool> checkGalleryPermission() async {
    if (Platform.isAndroid) {
      final storageStatus = await Permission.storage.status;
      final photosStatus = await Permission.photos.status;
      final videosStatus = await Permission.videos.status;

      debugPrint(
          'Current permission statuses - Storage: $storageStatus, Photos: $photosStatus, Videos: $videosStatus');

      if (_isApproved(storageStatus)) return true;
      if (_isApproved(photosStatus) || _isApproved(videosStatus)) return true;

      return false;
    } else {
      final status = await Permission.photos.status;
      debugPrint('Current permission status: $status');
      return _isApproved(status);
    }
  }

  static bool _isApproved(PermissionStatus status) {
    return status.isGranted || status.isLimited;
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
