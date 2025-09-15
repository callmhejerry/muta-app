import 'package:flutter/material.dart';
import 'package:muta_app/core/widgets/app_full_screen_loader.dart';

class LoaderService {
  LoaderService(this.navigatorKey);

  final GlobalKey<NavigatorState> navigatorKey;

  OverlayEntry? _entry;
  int _refCount = 0; // allows nested show() calls safely

  bool get isShowing => _entry != null;

  void show({String? message}) {
    _refCount++;
    if (_entry != null) return;

    final overlay = navigatorKey.currentState?.overlay;
    if (overlay == null) return;

    _entry = OverlayEntry(
      builder:
          (_) => Stack(
            children: [
              // Block gestures & back button
              const ModalBarrier(dismissible: false, color: Colors.transparent),
              // Content
              AppFullScreenLoader(message: message),
            ],
          ),
    );

    overlay.insert(_entry!);
  }

  void update({String? message}) {
    if (_entry == null) return;
    // Rebuild the entry with updated message
    _entry = OverlayEntry(
      builder:
          (_) => Stack(
            children: [
              const ModalBarrier(dismissible: false, color: Colors.transparent),
              AppFullScreenLoader(message: message),
            ],
          ),
    )..markNeedsBuild(); // mark rebuild (safe guard)
  }

  void hide() {
    if (_refCount > 0) _refCount--;
    if (_refCount > 0) return;

    _entry?.remove();
    _entry = null;
  }

  /// Forcefully remove regardless of refcount (e.g., on fatal error)
  void forceHide() {
    _refCount = 0;
    _entry?.remove();
    _entry = null;
  }
}
