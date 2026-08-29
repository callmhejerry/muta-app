import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:muta_app/core/utils/show_toast.dart';
import 'package:muta_app/core/widgets/app_button.dart';
import 'package:muta_app/core/router/router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class RemoteConfigService {
  final remoteConfig = FirebaseRemoteConfig.instance;

  void initialize() async {
    try {
      await remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 10),
          minimumFetchInterval: const Duration(hours: 24),
        ),
      );
      await remoteConfig.setDefaults({
        'latestAppVersion': '1.0.0',
        'minSupportedAppVersion': '1.0.0',
      });
      await remoteConfig.fetchAndActivate();
      remoteConfig.onConfigUpdated.listen((update) {
        checkVersion();
      });
    } catch (e) {
      debugPrint(e.toString());
      // showErrorMessage("Failed to get configuration.");
    }
  }

  bool isOutdated(String current, String target) {
    List<int> c = current.split('.').map(int.parse).toList();
    List<int> t = target.split('.').map(int.parse).toList();

    for (int i = 0; i < t.length; i++) {
      if (c.length <= i || t[i] > c[i]) return true;
      if (t[i] < c[i]) return false;
    }
    return false;
  }

  Future<String> _getCurrentVersion() async {
    final info = await PackageInfo.fromPlatform();
    return info.version; // e.g., "1.0.3"
  }

  void checkVersion() async {
    try {
      final latestVersion = remoteConfig.getString('latestAppVersion');
      final minSupportedVersion = remoteConfig.getString(
        'minSupportedAppVersion',
      );
      final currentAppVersion = await _getCurrentVersion();
      final appSize = remoteConfig.getInt('appSize');
      final appRating = remoteConfig.getString('appRating');
      final appStoreLink = remoteConfig.getString('appleStoreLink');
      final googlePlayLink = remoteConfig.getString('googlePlayLink');

      final context = AppRouter.rootNavigatorKey.currentContext;
      if (context == null && !context!.mounted) return;

      if (isOutdated(currentAppVersion, minSupportedVersion)) {
        showUpdateDialog(
          context,
          forceUpdate: true,
          appSize: appSize,
          version: latestVersion,
          appRating: appRating,
          appStoreLink: appStoreLink,
          googlePlayLink: googlePlayLink,
        ); // Can't continue without update
      }
    } catch (e) {
      debugPrint("Error checking version: $e");
      // Handle error, maybe show a dialog or log it
    }
  }

  void showUpdateDialog(
    BuildContext context, {
    required bool forceUpdate,
    required String version,
    required int appSize,
    required String appRating,
    required String appStoreLink,
    required String googlePlayLink,
  }) {
    showModalBottomSheet(
      isDismissible: !forceUpdate,
      context: context,
      clipBehavior: Clip.antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
      ),
      builder: (context) {
        final platform = Theme.of(context).platform;
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              switch (platform) {
                TargetPlatform.android => SvgPicture.asset(
                  'assets/svgs/google-play.svg',
                ),
                TargetPlatform.iOS => SvgPicture.asset(
                  'assets/svgs/apple-store.svg',
                ),
                _ => SizedBox.shrink(),
              },
              Gap(12),
              Text(
                'Update available',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              ),
              Gap(11),
              Text(
                'This version is currently outdated, please download the latest version to continue using the app',
                style: TextStyle(fontSize: 15, color: Color(0xff4D4D4D)),
              ),
              SizedBox(height: 23),
              Row(
                children: [
                  Container(
                    height: 45,
                    width: 45,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: .25),
                          blurRadius: 2,
                          offset: Offset(0, 0.55),
                        ),
                      ],
                    ),
                    child: Center(
                      child: SvgPicture.asset(
                        'assets/logo/app_logo.svg',
                        height: 16,
                        width: 24,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Gap(12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Muta Fit - Stay Fit, Healthy and connected",
                          style: AppText.tinyText.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Color(0xff4D4D4D),
                          ),
                        ),
                        Row(
                          spacing: 10,
                          children: [
                            Row(
                              children: [
                                Text(
                                  appRating,
                                  style: AppText.smallText.copyWith(
                                    color: Color(0xff4D4D4D),
                                  ),
                                ),
                                SvgPicture.asset(
                                  'assets/svgs/app_rating.svg',
                                  height: 16,
                                  width: 16,
                                  fit: BoxFit.cover,
                                ),
                              ],
                            ),
                            Text(
                              "$appSize MB",
                              style: AppText.smallText.copyWith(
                                color: Color(0xff4D4D4D),
                              ),
                            ),
                            Text(
                              'Version $version',
                              style: AppText.smallText.copyWith(
                                color: Color(0xff4D4D4D),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Gap(35),
              AppPrimaryButton(
                child: Text("Update", style: AppText.buttonText),
                onTap: () {
                  try {
                    launchUrl(
                      Uri.parse(
                        platform == TargetPlatform.android
                            ? googlePlayLink
                            : appStoreLink,
                      ), // Replace with real link
                      mode: LaunchMode.externalApplication,
                    );
                  } catch (e, stackTrace) {
                    debugPrint("Error launching URL: $e");
                    showErrorMessage(
                      "Failed to open the link. Please try again later.",
                      error: e,
                      stackTrace: stackTrace,
                    );
                  }
                },
              ),
              Gap(16),
            ],
          ),
        );
      },
    );
  }
}
