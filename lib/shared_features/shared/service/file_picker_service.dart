// lib/services/file_picker_service.dart

import 'dart:async';
import 'dart:typed_data';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:file_picker/file_picker.dart';

import 'dart:io' show Platform;

import 'package:permission_handler/permission_handler.dart';

/// Model returned by the service — stable across platforms.
class PickedFile {
  final String name;
  final String? path; // may be null on web
  final Uint8List? bytes; // if available (web or when requested)
  final int? size; // bytes

  PickedFile({required this.name, this.path, this.bytes, this.size});

  bool get hasBytes => bytes != null;
}

/// High-level errors from FilePickerService.
class FilePickerException implements Exception {
  final String message;
  FilePickerException(this.message);
  @override
  String toString() => 'FilePickerException: $message';
}

/// Abstraction for picking files.
abstract class FilePickerService {
  /// Pick a single file.
  ///
  /// [allowedExtensions]: restricts by extension (eg ['jpg','png','pdf']).
  /// [withData]: if true, reads bytes into memory (useful on web or when you need to upload directly).
  /// [maxSizeBytes]: if >0, rejects files larger than this.
  /// [timeout]: optional timeout for the pick operation.
  Future<PickedFile?> pickFile({
    List<String>? allowedExtensions,
    bool allowCompression = false,
    bool withData = false,
    int maxSizeBytes = 0,
    Duration? timeout,
    FileType type = FileType.custom,
  });

  /// Pick multiple files.
  Future<List<PickedFile>> pickFiles({
    List<String>? allowedExtensions,
    bool withData = false,
    int maxTotalSizeBytes = 0,
    Duration? timeout,
    FileType type = FileType.custom,
  });

  /// Pick a directory (returns selected directory path on supported platforms).
  Future<String?> pickDirectory({Duration? timeout});
}

/// Implementation using file_picker + optional permission checks.
class FilePickerServiceImpl implements FilePickerService {
  Future<void> _ensurePermissionsIfNeeded() async {
    if (kIsWeb) return;
    if (!Platform.isAndroid && !Platform.isIOS) return;

    if (Platform.isIOS) {
      // iOS grants sandbox access implicitly
      return;
    }

    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        request(Permission.storage);
      } else {
        //  use [Permission.photos.status]
      }
    }
  }

  Future<void> request(Permission perm) async {
    final status = await perm.request();
    if (!status.isGranted) {
      throw FilePickerException('Permission not granted: ${perm.toString()}');
    }
  }

  Future<T?> _withTimeout<T>(Future<T> future, Duration? timeout) {
    if (timeout == null) return future;
    return future.timeout(
      timeout,
      onTimeout: () {
        throw FilePickerException(
          'File selection timed out after ${timeout.inSeconds}s',
        );
      },
    );
  }

  @override
  Future<PickedFile?> pickFile({
    List<String>? allowedExtensions,
    bool allowCompression = false,
    bool withData = false,
    int maxSizeBytes = 0,
    Duration? timeout,
    FileType type = FileType.custom,
  }) async {
    try {
      await _ensurePermissionsIfNeeded();

      final resultFuture = FilePicker.pickFile(
        type: type,
        allowedExtensions: allowedExtensions,
      );

      final result = await _withTimeout(resultFuture, timeout);

      if (result == null) {
        return null; // user cancelled
      }

      final f = result.xFile;

      final int size = await f.length();
      if (maxSizeBytes > 0 && size > maxSizeBytes) {
        throw FilePickerException(
          'Selected file "${f.name}" exceeds maximum allowed size ($maxSizeBytes bytes). Actual: $size bytes.',
        );
      }

      final Uint8List bytes = await f.readAsBytes();
      return PickedFile(name: f.name, path: f.path, bytes: bytes, size: size);
    } on FilePickerException {
      rethrow;
    } catch (e) {
      throw FilePickerException('Failed to pick file: $e');
    }
  }

  @override
  Future<List<PickedFile>> pickFiles({
    List<String>? allowedExtensions,
    bool withData = false,
    int maxTotalSizeBytes = 0,
    Duration? timeout,
    FileType type = FileType.custom,
  }) async {
    try {
      await _ensurePermissionsIfNeeded();

      final resultFuture = FilePicker.pickFiles(
        type: type,
        allowedExtensions: allowedExtensions,
      );

      final result = await _withTimeout(resultFuture, timeout);

      if (result == null || result.isEmpty) return <PickedFile>[];

      int totalSize = 0;
      final List<PickedFile> picked = [];
      for (final f in result) {
        totalSize += f.lengthSync() ?? 0;
        if (maxTotalSizeBytes > 0 && totalSize > maxTotalSizeBytes) {
          throw FilePickerException(
            'Total selected files size exceeds allowed maximum ($maxTotalSizeBytes bytes).',
          );
        }

        final bytes = await f.readAsBytes();

        picked.add(
          PickedFile(
            name: f.name,
            path: f.path,
            bytes: bytes,
            size: f.lengthSync(),
          ),
        );
      }
      return picked;
    } on FilePickerException {
      rethrow;
    } catch (e) {
      throw FilePickerException('Failed to pick files: $e');
    }
  }

  @override
  Future<String?> pickDirectory({Duration? timeout}) async {
    try {
      await _ensurePermissionsIfNeeded();

      // Not supported on web currently.
      if (kIsWeb) {
        throw FilePickerException('Directory picking is unsupported on Web.');
      }

      final resultFuture = FilePicker.getDirectoryPath();
      final path = await _withTimeout(resultFuture, timeout);
      // result is null if cancelled
      return path;
    } catch (e) {
      throw FilePickerException('Failed to pick directory: $e');
    }
  }
}
