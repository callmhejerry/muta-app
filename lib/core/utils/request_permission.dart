import 'dart:io';

import 'package:flutter/material.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:permission_handler/permission_handler.dart';

Future<bool> checkAndRequestPermission() async {
  PermissionStatus status;

  if (Platform.isIOS) {
    // For iOS, generally Permission.photos is used for photo library access.
    status = await Permission.photos.status;
    if (status.isDenied || status.isRestricted) {
      status = await Permission.photos.request();
    }
  } else {
    // For Android, Permission.storage is used for general storage access.
    // On Android 13 (API 33) and above, READ_MEDIA_IMAGES is often needed
    // for reading, but image_gallery_saver handles writing to MediaStore
    // without explicit WRITE_EXTERNAL_STORAGE for newer versions.
    // We'll request storage for broader compatibility.
    status = await Permission.storage.status;
    if (status.isDenied || status.isRestricted) {
      status = await Permission.storage.request();
    }
  }

  if (status.isGranted) {
    return true;
  } else if (status.isPermanentlyDenied) {
    // If permission is permanently denied, direct the user to app settings.
    _showSnackBar(
      'Permission permanently denied. Please enable it in settings.',
    );
    // openAppSettings(); // Opens app settings for the user
    return false;
  } else {
    _showSnackBar('Permission denied. Cannot save screenshot.');
    return false;
  }
}

void _showSnackBar(String message) {
  final context = AppRouter.rootNavigatorKey.currentContext;
  if (context == null) return;
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}
