import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// #33 — device responsiveness (tested on Redmi Pad Pro and Samsung Z Fold).
///
/// The app's screens are designed for phone widths. On tablets and unfolded
/// foldables they stretched edge-to-edge, pushing buttons to the corners and
/// below the fold. This frame, installed once in `MaterialApp.builder`:
///  * keeps the layout at a comfortable phone/small-tablet width and centres
///    it on wide screens (dialogs and bottom sheets follow, because they live
///    inside the same navigator);
///  * caps very large system font sizes so text can't push buttons off-screen;
///  * locks phones to portrait (no more rotating the phone to reach the back
///    button) while tablets and unfolded foldables may rotate.
class ResponsiveAppFrame extends StatefulWidget {
  final Widget child;
  static const double maxContentWidth = 640;
  static const double tabletShortestSide = 600;
  static const double maxTextScale = 1.3;

  const ResponsiveAppFrame({super.key, required this.child});

  @override
  State<ResponsiveAppFrame> createState() => _ResponsiveAppFrameState();
}

class _ResponsiveAppFrameState extends State<ResponsiveAppFrame> {
  bool? _wasTablet;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isTablet =
        MediaQuery.sizeOf(context).shortestSide >=
        ResponsiveAppFrame.tabletShortestSide;
    if (_wasTablet != isTablet) {
      _wasTablet = isTablet;
      SystemChrome.setPreferredOrientations(
        isTablet
            ? DeviceOrientation.values
            : const [DeviceOrientation.portraitUp],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final width = media.size.width;
    final contentWidth = math.min(width, ResponsiveAppFrame.maxContentWidth);
    final sidePadding = (width - contentWidth) / 2;

    final clampedText = media.textScaler.clamp(
      minScaleFactor: 0.85,
      maxScaleFactor: ResponsiveAppFrame.maxTextScale,
    );

    Widget child = MediaQuery(
      data: media.copyWith(textScaler: clampedText),
      child: widget.child,
    );

    if (sidePadding <= 0) return child;

    // Wide screen: centre the app and tell it how wide it really is, so
    // layouts based on MediaQuery size behave like on a large phone.
    return ColoredBox(
      color: const Color(0xffF3F4F6),
      child: Center(
        child: SizedBox(
          width: contentWidth,
          child: MediaQuery(
            data: media.copyWith(
              textScaler: clampedText,
              size: Size(contentWidth, media.size.height),
            ),
            child: ClipRect(child: widget.child),
          ),
        ),
      ),
    );
  }
}

/// For screens built as `Column` + `Spacer` (welcome/success pages): fills
/// the screen when there is room and scrolls instead of overflowing on
/// short or landscape screens.
class ScrollableFill extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  const ScrollableFill({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        padding: padding,
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: constraints.maxHeight),
          child: IntrinsicHeight(child: child),
        ),
      ),
    );
  }
}
