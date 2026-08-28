import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';

import 'package:muta_app/core/theme/app_colors.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/int_extention.dart';
import 'package:muta_app/user_app/features/home/blocs/health_nugget_bloc/health_nugget_bloc.dart';
import 'package:muta_app/user_app/features/home/blocs/health_nugget_bloc/health_nugget_state.dart';
import 'package:muta_app/user_app/features/home/domain/entities/health_nugget_entity.dart';
import 'package:path_provider/path_provider.dart';
import 'package:saver_gallery/saver_gallery.dart';
import 'package:share_plus/share_plus.dart';

class HealthNuggetScreen extends StatefulWidget {
  const HealthNuggetScreen({super.key});

  @override
  State<HealthNuggetScreen> createState() => _HealthNuggetScreenState();
}

class _HealthNuggetScreenState extends State<HealthNuggetScreen> {
  final GlobalKey globalKey = GlobalKey();
  bool _isSharing = false;
  bool _isSaving = false;

  /// Captures the widget associated with the globalKey as a PNG image.
  Future<Uint8List?> _capturePng() async {
    try {
      // Find the render object associated with the GlobalKey.
      // This is the actual UI element on the screen.
      RenderRepaintBoundary boundary =
          globalKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      // Convert the render object to an image. The pixel ratio can be adjusted
      // for higher or lower quality images. 3.0 is typically good for high-res.
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);

      // Convert the ui.Image to ByteData (PNG format).
      ByteData? byteData = await image.toByteData(
        format: ui.ImageByteFormat.png,
      );
      if (byteData != null) {
        return byteData.buffer.asUint8List();
      }
    } catch (e) {
      // Log any errors that occur during the capture process.
      debugPrint("Error capturing widget: $e");
      _showSnackBar('Failed to capture screenshot.');
    }
    return null;
  }

  Future<bool> _saveScreenshot() async {
    setState(() {
      _isSaving = true;
      debugPrint("Set _isSaving to $_isSaving");
    });

    // bool hasPermission = await checkAndRequestPermission();
    // if (!hasPermission) {
    //   setState(() {
    //     _isSaving = false;
    //   });
    //   return false; // Exit if permission is not granted
    // }
    final Uint8List? pngBytes = await _capturePng();
    if (pngBytes != null) {
      try {
        // Save
        //the image to the gallery using image_gallery_saver package.

        final imageName =
            "Health_Nugget_screenshot_${DateTime.now().millisecondsSinceEpoch}";

        final result = await SaverGallery.saveImage(
          pngBytes,
          quality: 90,
          fileName: imageName,
          skipIfExists: false,
        );

        debugPrint("Image saved: $result");
        if (result.isSuccess) {
          _showSnackBar('Screenshot saved to gallery!');
          return true;
        } else {
          _showSnackBar('Failed to save screenshot: ${result.errorMessage}');
        }
      } catch (e) {
        debugPrint("Error saving image: $e");
        _showSnackBar('Failed to save screenshot.');
      }
    } else {
      _showSnackBar('No image data to save.');
    }

    setState(() {
      _isSaving = false;
    });
    return false;
  }

  /// Shares the captured image using the device's share sheet.
  Future<void> _shareScreenshot(HealthNuggetEntity healthNugget) async {
    setState(() {
      _isSharing = true;
      debugPrint("Set _isSharing to $_isSharing");
    });

    final Uint8List? pngBytes = await _capturePng();
    if (pngBytes != null) {
      try {
        // Get a temporary directory to store the image file for sharing.
        final directory = await getTemporaryDirectory();
        final filePath =
            '${directory.path}/widget_screenshot_${DateTime.now().millisecondsSinceEpoch}.png';
        final file = File(filePath);
        await file.writeAsBytes(pngBytes);

        // Share the image file using share_plus package.

        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(filePath)],
            text: healthNugget.healthNugget,
            title: 'Health Nugget',
            subject: 'Health Nugget',
          ),
        );
      } catch (e) {
        debugPrint("Error sharing image: $e");
        _showSnackBar('Failed to share screenshot.');
      }
    } else {
      _showSnackBar('No image data to share.');
    }

    setState(() {
      _isSharing = false;
    });
  }

  /// Helper to show a SnackBar message.
  void _showSnackBar(String message) {
    if (mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    }
  }

  late final HealthNuggetBloc healthNuggetBloc;
  @override
  void initState() {
    super.initState();
    healthNuggetBloc = context.read<HealthNuggetBloc>();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<HealthNuggetBloc, HealthNuggetBlocState>(
      buildWhen: (prev, current) =>
          prev.healthNuggetEntity?.id != current.healthNuggetEntity?.id,
      builder: (context, state) {
        final healthNugget = state.healthNuggetEntity!;
        return Scaffold(
          backgroundColor: AppColors.primaryColor,
          body: SafeArea(
            child: Stack(
              children: [
                Positioned.fill(
                  child: RepaintBoundary(
                    key: globalKey,
                    child: ColoredBox(
                      color: AppColors.primaryColor,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Gap(30),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset('assets/svgs/white-logo.svg'),
                              ],
                            ),
                          ),
                          Gap(103),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 30.0,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10,
                                      horizontal: 18,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: Color(0xffD0DCD9),
                                        width: 2,
                                      ),
                                      borderRadius: BorderRadius.circular(50),
                                    ),
                                    child: Text(
                                      'HEALTH NUGGET',
                                      style: AppText.bodyBase.copyWith(
                                        color: Color(0xffD0DCD9),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                  Gap(18),
                                  Text(
                                    healthNugget.healthNugget,
                                    style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Gap(30),
                          Align(
                            alignment: Alignment.centerRight,
                            child: SvgPicture.asset(
                              'assets/svgs/muta-fit-wave-1.svg',
                            ),
                          ),
                          Gap(20),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  top: 30,
                  left: 0,
                  right: 16,
                  child: Row(
                    spacing: 20,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      InkWell(
                        onTap: () {
                          healthNuggetBloc.likeAndUnlike(id: healthNugget.id);
                        },
                        child: Column(
                          spacing: 2.4,
                          children: [
                            BlocSelector<
                              HealthNuggetBloc,
                              HealthNuggetBlocState,
                              bool
                            >(
                              selector: (state) =>
                                  state.healthNuggetEntity?.hasLiked ?? false,
                              builder: (context, hasLiked) {
                                if (hasLiked) {
                                  return Icon(
                                    Icons.favorite,
                                    color: Colors.white,
                                  );
                                }
                                return SvgPicture.asset(
                                  'assets/svgs/fave-outlined.svg',
                                );
                              },
                            ),
                            BlocSelector<
                              HealthNuggetBloc,
                              HealthNuggetBlocState,
                              int
                            >(
                              selector: (state) =>
                                  state.healthNuggetEntity?.likes ?? 0,
                              builder: (context, likes) {
                                return Text(
                                  likes.formatNumber(),
                                  style: AppText.tinyText.copyWith(
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),

                      InkWell(
                        onTap: () async {
                          final saved = await _saveScreenshot();
                          if (saved) {
                            healthNuggetBloc.increaseDownloadCount(
                              id: healthNugget.id,
                            );
                          }
                        },
                        child: Column(
                          spacing: 2.4,
                          children: [
                            SvgPicture.asset('assets/svgs/download.svg'),
                            BlocSelector<
                              HealthNuggetBloc,
                              HealthNuggetBlocState,
                              int
                            >(
                              selector: (state) =>
                                  state.healthNuggetEntity?.downloads ?? 0,
                              builder: (context, downloads) {
                                return Text(
                                  downloads.formatNumber(),
                                  style: AppText.tinyText.copyWith(
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () async {
                          await _shareScreenshot(healthNugget);
                          healthNuggetBloc.increaseShareCount(
                            id: healthNugget.id,
                          );
                        },
                        child: Column(
                          spacing: 2.4,
                          children: [
                            SvgPicture.asset('assets/svgs/share.svg'),
                            BlocSelector<
                              HealthNuggetBloc,
                              HealthNuggetBlocState,
                              int
                            >(
                              selector: (state) =>
                                  state.healthNuggetEntity?.shares ?? 0,
                              builder: (context, shares) {
                                return Text(
                                  shares.formatNumber(),
                                  style: AppText.tinyText.copyWith(
                                    color: Colors.white,
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        onTap: () => Navigator.pop(context),
                        child: SvgPicture.asset('assets/svgs/cancel.svg'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
