import 'dart:io';
import 'dart:typed_data';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:muta_app/core/theme/app_colors.dart';
import 'package:permission_handler/permission_handler.dart';

class ImageService {
  static final ImageService _instance = ImageService._internal();
  factory ImageService() => _instance;
  ImageService._internal();

  final ImagePicker _picker = ImagePicker();

  /// Picks, crops, and compresses an image from the user's device
  /// Returns the processed image file or null if operation was cancelled/failed
  Future<File?> pickAndProcessImage({
    ImageSource source = ImageSource.gallery,
    int maxSizeInKB = 2048, // 2MB default, but you mentioned 2KB
    int imageQuality = 85,
    int maxWidth = 1920,
    int maxHeight = 1080,
    CropStyle cropStyle = CropStyle.circle,
    List<CropAspectRatioPreset> aspectRatioPresets = const [
      CropAspectRatioPreset.original,
      CropAspectRatioPreset.square,
    ],
  }) async {
    try {
      // // Check and request permissions
      // if (!await _checkPermissions(source)) {
      //   throw Exception('Permission denied');
      // }

      // Pick image
      final XFile? pickedFile = await _picker.pickImage(
        source: source,
        imageQuality: imageQuality,
        maxWidth: maxWidth.toDouble(),
        maxHeight: maxHeight.toDouble(),
      );

      if (pickedFile == null) {
        return null; // User cancelled
      }

      // Crop image
      final File? croppedFile = await _cropImage(
        pickedFile.path,
        cropStyle: cropStyle,
        aspectRatioPresets: aspectRatioPresets,
      );

      if (croppedFile == null) {
        return null; // User cancelled cropping
      }

      // Check file size and compress if needed
      final File processedFile = await _compressImageIfNeeded(
        croppedFile,
        maxSizeInKB: maxSizeInKB,
        quality: imageQuality,
      );

      return processedFile;
    } catch (e) {
      debugPrint('Error processing image: $e');
      rethrow;
    }
  }

  /// Shows a dialog to let user choose between camera and gallery
  Future<File?> pickAndProcessImageWithDialog(
    BuildContext context, {
    int maxSizeInKB = 2048,
    int imageQuality = 85,
    int maxWidth = 1920,
    int maxHeight = 1080,
    CropStyle cropStyle = CropStyle.rectangle,
  }) async {
    ImageSource? source = await _showImageSourceDialog(context);
    if (source == null) return null;

    return await pickAndProcessImage(
      source: source,
      maxSizeInKB: maxSizeInKB,
      imageQuality: imageQuality,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      cropStyle: cropStyle,
    );
  }

  /// Check permissions based on image source
  Future<bool> _checkPermissions(ImageSource source) async {
    if (source == ImageSource.camera) {
      final cameraStatus = await Permission.camera.request();
      return cameraStatus.isGranted;
    } else {
      // For gallery access
      if (Platform.isAndroid) {
        // Android 13+ uses different permissions
        if (await _isAndroid13OrAbove()) {
          final photoStatus = await Permission.photos.request();
          return photoStatus.isGranted;
        } else {
          final storageStatus = await Permission.storage.request();
          return storageStatus.isGranted;
        }
      } else if (Platform.isIOS) {
        final photoStatus = await Permission.photos.request();
        return photoStatus.isGranted;
      }
    }
    return true;
  }

  /// Check if Android version is 13 or above
  Future<bool> _isAndroid13OrAbove() async {
    if (Platform.isAndroid) {
      var androidInfo = await DeviceInfoPlugin().androidInfo;
      return androidInfo.version.sdkInt >= 33;
    }
    return false;
  }

  /// Crop the selected image
  Future<File?> _cropImage(
    String imagePath, {
    CropStyle cropStyle = CropStyle.rectangle,
    List<CropAspectRatioPreset> aspectRatioPresets = const [
      CropAspectRatioPreset.original,
      CropAspectRatioPreset.square,
      CropAspectRatioPreset.ratio3x2,
      CropAspectRatioPreset.ratio4x3,
      CropAspectRatioPreset.ratio16x9,
    ],
  }) async {
    try {
      final CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: imagePath,

        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: 'Crop Image',
            toolbarColor: AppColors.primaryColor,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
            cropStyle: cropStyle,
            aspectRatioPresets: aspectRatioPresets,
          ),
          IOSUiSettings(
            title: 'Crop Image',
            aspectRatioPresets: aspectRatioPresets,
            cropStyle: cropStyle,
          ),
        ],
      );

      return croppedFile != null ? File(croppedFile.path) : null;
    } catch (e) {
      debugPrint('Error cropping image: $e');
      return null;
    }
  }

  /// Compress image if it exceeds the maximum size
  Future<File> _compressImageIfNeeded(
    File imageFile, {
    required int maxSizeInKB,
    int quality = 85,
  }) async {
    try {
      // Get current file size in KB
      final int fileSizeInKB = await imageFile.length() ~/ 1024;

      debugPrint('Original image size: ${fileSizeInKB}KB');

      // If file is already under the limit, return as is
      if (fileSizeInKB <= maxSizeInKB) {
        debugPrint('Image size is within limit, no compression needed');
        return imageFile;
      }

      // Generate a unique filename for compressed image
      final String targetPath = imageFile.path.replaceAll(
        '.jpg',
        '_compressed_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      File compressedFile = imageFile;
      int currentQuality = quality;
      int attempts = 0;
      const int maxAttempts = 5;

      // Compress iteratively until we reach the target size or max attempts
      while (attempts < maxAttempts) {
        final Uint8List? compressedData =
            await FlutterImageCompress.compressWithFile(
              compressedFile.absolute.path,
              quality: currentQuality,
              format: CompressFormat.jpeg,
            );

        if (compressedData == null) {
          throw Exception('Failed to compress image');
        }

        // Write compressed data to file
        compressedFile = File(targetPath);
        await compressedFile.writeAsBytes(compressedData);

        final int compressedSizeInKB = compressedData.length ~/ 1024;
        debugPrint(
          'Compressed image size (attempt ${attempts + 1}): ${compressedSizeInKB}KB with quality: $currentQuality',
        );

        // If we've reached the target size, break
        if (compressedSizeInKB <= maxSizeInKB) {
          debugPrint(
            'Successfully compressed image to ${compressedSizeInKB}KB',
          );
          break;
        }

        // Reduce quality for next attempt
        currentQuality = (currentQuality * 0.7).round();
        if (currentQuality < 10) currentQuality = 10;

        attempts++;
      }

      return compressedFile;
    } catch (e) {
      debugPrint('Error compressing image: $e');
      return imageFile; // Return original if compression fails
    }
  }

  /// Show dialog to choose image source
  Future<ImageSource?> _showImageSourceDialog(BuildContext context) async {
    return await showDialog<ImageSource>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Select Image Source'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('Camera'),
                onTap: () => Navigator.of(context).pop(ImageSource.camera),
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('Gallery'),
                onTap: () => Navigator.of(context).pop(ImageSource.gallery),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  /// Get image file size in KB
  Future<int> getImageSizeInKB(File imageFile) async {
    return await imageFile.length() ~/ 1024;
  }

  /// Get image file size in MB
  Future<double> getImageSizeInMB(File imageFile) async {
    final int bytes = await imageFile.length();
    return bytes / (1024 * 1024);
  }
}
