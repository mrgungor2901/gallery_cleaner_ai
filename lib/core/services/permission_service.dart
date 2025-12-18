import 'package:flutter/foundation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:device_info_plus/device_info_plus.dart';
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
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      // Android 13 (API 33) ve üzeri için granular permissions
      if (androidInfo.version.sdkInt >= 33) {
        debugPrint('Requesting granular permissions for Android 13+');
        final statuses = await [
          Permission.photos,
          Permission.videos,
        ].request();

        final photosGranted = statuses[Permission.photos]?.isGranted ?? false;
        final videosGranted = statuses[Permission.videos]?.isGranted ?? false;

        debugPrint('Photos permission: $photosGranted');
        debugPrint('Videos permission: $videosGranted');

        return photosGranted && videosGranted;
      } else {
        // Android 12 ve altı için storage permission
        debugPrint('Requesting storage permission for Android <13');
        final status = await Permission.storage.request();
        debugPrint('Storage permission status: $status');
        return status.isGranted;
      }
    } else {
      // iOS için photos permission
      debugPrint('Requesting photos permission for iOS');
      final status = await Permission.photos.request();
      debugPrint('Photos permission status: $status');
      return status.isGranted;
    }
  }

  static Future<bool> checkGalleryPermission() async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        final photosStatus = await Permission.photos.status;
        final videosStatus = await Permission.videos.status;
        debugPrint('Photos status: $photosStatus, Videos status: $videosStatus');
        return photosStatus.isGranted && videosStatus.isGranted;
      } else {
        final status = await Permission.storage.status;
        debugPrint('Storage status: $status');
        return status.isGranted;
      }
    } else {
      final status = await Permission.photos.status;
      debugPrint('Photos status: $status');
      return status.isGranted;
    }
  }

  static Future<void> openSettings() async {
    await openAppSettings();
  }
}
