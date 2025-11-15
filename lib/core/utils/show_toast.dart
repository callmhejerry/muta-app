import 'package:flutter/material.dart';
import 'package:muta_app/core/observability/app_logger.dart';
import 'package:muta_app/core/theme/app_text.dart';
import 'package:toastification/toastification.dart';

void showErrorMessage(
  String errorMessage, {
  required StackTrace? stackTrace,
  required dynamic error,
  String? title,
  Duration? duration,
  BuildContext? context,
}) {
  AppLogger.e(errorMessage, error, stackTrace);
  toastification.show(
    callbacks: ToastificationCallbacks(),
    context: context,
    type: ToastificationType.error,
    style: ToastificationStyle.fillColored,
    title: title != null ? Text(title) : null,
    description: Text(errorMessage),
    alignment: Alignment.bottomCenter,
    autoCloseDuration: duration ?? const Duration(seconds: 6),
    borderRadius: BorderRadius.circular(12.0),
    boxShadow: lowModeShadow,
    showProgressBar: false,
  );
}

void showInfoMessage(
  String info, {
  String? title,
  Duration? duration,
  BuildContext? context,
}) {
  toastification.show(
    callbacks: ToastificationCallbacks(),
    context: context,
    type: ToastificationType.info,
    style: ToastificationStyle.fillColored,
    primaryColor: Colors.black,
    title:
        title != null
            ? Text(
              title,
              style: AppText.smallText.copyWith(color: Colors.white),
            )
            : null,
    description: Text(
      info,
      style: AppText.tinyText.copyWith(
        color: Colors.white.withValues(alpha: .8),
      ),
    ),
    alignment: Alignment.bottomCenter,
    autoCloseDuration: duration ?? const Duration(seconds: 6),
    borderRadius: BorderRadius.circular(12.0),
    boxShadow: lowModeShadow,
    showProgressBar: false,
  );
}

void showSuccessMessage(String successMessage, {String? title}) {
  toastification.show(
    type: ToastificationType.success,
    style: ToastificationStyle.fillColored,
    title: title != null ? Text(title) : null,
    description: Text(successMessage),
    alignment: Alignment.bottomCenter,
    autoCloseDuration: const Duration(seconds: 3),
    foregroundColor: Colors.white,
    borderRadius: BorderRadius.circular(12.0),
    boxShadow: lowModeShadow,
    showProgressBar: false,
  );
}
