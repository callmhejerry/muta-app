import 'package:flutter/material.dart';

class CustomPopupMenuController {
  OverlayEntry? _overlayEntry;

  void removeOverlay() {
    _overlayEntry?.remove();
    _overlayEntry = null;
  }

  void setOverlay(OverlayEntry overlay) {
    _overlayEntry = overlay;
  }
}

class CustomPopupMenu extends StatefulWidget {
  final Widget child;
  final Widget content;
  final Offset? relativePosition; // Position relative to child widget
  final PopupAlignment alignment; // How to align the popup relative to child
  final double? width;
  final double? height;
  final Color backgroundColor;
  final double borderRadius;
  final List<BoxShadow>? boxShadow;
  final EdgeInsetsGeometry? padding;
  final Duration animationDuration;
  final BoxBorder? border;
  final CustomPopupMenuController popupMenuController;

  const CustomPopupMenu({
    super.key,
    required this.child,
    required this.content,
    this.relativePosition, // If null, uses alignment
    this.alignment = PopupAlignment.bottomCenter,
    this.width,
    this.height,
    this.backgroundColor = Colors.white,
    this.borderRadius = 8.0,
    this.boxShadow,
    this.padding,
    this.border,
    required this.popupMenuController,
    this.animationDuration = const Duration(milliseconds: 200),
  });

  @override
  State<CustomPopupMenu> createState() => _CustomPopupMenuState();
}

class _CustomPopupMenuState extends State<CustomPopupMenu>
    with SingleTickerProviderStateMixin {
  final GlobalKey _childKey = GlobalKey();
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  late CustomPopupMenuController controller;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
    );

    _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    controller = widget.popupMenuController;
  }

  @override
  void dispose() {
    _animationController.dispose();
    controller.removeOverlay();
    super.dispose();
  }

  void _showPopup() {
    if (controller._overlayEntry != null) return;

    controller.setOverlay(_createOverlayEntry());
    Overlay.of(context).insert(controller._overlayEntry!);
    _animationController.forward();
  }

  void _hidePopup() {
    if (controller._overlayEntry == null) return;

    _animationController.reverse().then((_) {
      controller.removeOverlay();
    });
  }

  Offset _calculatePosition() {
    final RenderBox? renderBox =
        _childKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return Offset.zero;

    final childPosition = renderBox.localToGlobal(Offset.zero);
    final childSize = renderBox.size;
    final popupWidth = widget.width ?? 200;
    final popupHeight = widget.height ?? 100;

    // If custom relative position is provided, use it
    if (widget.relativePosition != null) {
      final displacedHeight = childPosition.dy + popupHeight;
      final screenHeight = MediaQuery.sizeOf(context).height;
      final positionY =
          displacedHeight + 50 > screenHeight
              ? childPosition.dy - popupHeight
              : childPosition.dy + widget.relativePosition!.dy;

      return Offset(childPosition.dx + widget.relativePosition!.dx, positionY);
    }

    // Otherwise, use alignment-based positioning
    switch (widget.alignment) {
      case PopupAlignment.topLeft:
        return Offset(childPosition.dx, childPosition.dy - popupHeight - 8);
      case PopupAlignment.topCenter:
        return Offset(
          childPosition.dx + (childSize.width / 2) - (popupWidth / 2),
          childPosition.dy - popupHeight - 8,
        );
      case PopupAlignment.topRight:
        return Offset(
          childPosition.dx + childSize.width - popupWidth,
          childPosition.dy - popupHeight - 8,
        );
      case PopupAlignment.bottomLeft:
        return Offset(
          childPosition.dx,
          childPosition.dy + childSize.height + 8,
        );
      case PopupAlignment.bottomCenter:
        return Offset(
          childPosition.dx + (childSize.width / 2) - (popupWidth / 2),
          childPosition.dy + childSize.height + 8,
        );
      case PopupAlignment.bottomRight:
        return Offset(
          childPosition.dx + childSize.width - popupWidth,
          childPosition.dy + childSize.height + 8,
        );
      case PopupAlignment.leftTop:
        return Offset(childPosition.dx - popupWidth - 8, childPosition.dy);
      case PopupAlignment.leftCenter:
        return Offset(
          childPosition.dx - popupWidth - 8,
          childPosition.dy + (childSize.height / 2) - (popupHeight / 2),
        );
      case PopupAlignment.leftBottom:
        return Offset(
          childPosition.dx - popupWidth - 8,
          childPosition.dy + childSize.height - popupHeight,
        );
      case PopupAlignment.rightTop:
        return Offset(childPosition.dx + childSize.width + 8, childPosition.dy);
      case PopupAlignment.rightCenter:
        return Offset(
          childPosition.dx + childSize.width + 8,
          childPosition.dy + (childSize.height / 2) - (popupHeight / 2),
        );
      case PopupAlignment.rightBottom:
        return Offset(
          childPosition.dx + childSize.width + 8,
          childPosition.dy + childSize.height - popupHeight,
        );
      case PopupAlignment.center:
        return Offset(
          childPosition.dx + (childSize.width / 2) - (popupWidth / 2),
          childPosition.dy + (childSize.height / 2) - (popupHeight / 2),
        );
    }
  }

  OverlayEntry _createOverlayEntry() {
    return OverlayEntry(
      builder:
          (context) => GestureDetector(
            onTap: _hidePopup,
            behavior: HitTestBehavior.translucent,
            child: SizedBox(
              width: double.infinity,
              height: double.infinity,
              child: Stack(
                children: [
                  // Transparent background to capture taps outside
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: Colors.transparent,
                  ),
                  // Popup content
                  _buildPopupContent(),
                ],
              ),
            ),
          ),
    );
  }

  Widget _buildPopupContent() {
    final position = _calculatePosition();

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Positioned(
          left: position.dx,
          top: position.dy,
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: GestureDetector(
                onTap: () {}, // Prevent popup from closing when tapping inside
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    width: widget.width,
                    height: widget.height,
                    decoration: BoxDecoration(
                      color: widget.backgroundColor,
                      border: widget.border,
                      borderRadius: BorderRadius.circular(widget.borderRadius),
                      boxShadow:
                          widget.boxShadow ??
                          [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.15),
                              blurRadius: 10,
                              offset: Offset(0, 4),
                            ),
                          ],
                    ),
                    child: widget.content,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: _childKey,
      onTap: _showPopup,
      child: widget.child,
    );
  }
}

// // Alternative version with automatic positioning relative to child
// class AutoPositionedPopupMenu extends StatefulWidget {
//   final Widget child;
//   final Widget content;
//   final PopupPosition position;
//   final double offset;
//   final double? width;
//   final double? height;
//   final Color backgroundColor;
//   final double borderRadius;
//   final List<BoxShadow>? boxShadow;
//   final EdgeInsetsGeometry? padding;
//   final Duration animationDuration;

//   const AutoPositionedPopupMenu({
//     super.key,
//     required this.child,
//     required this.content,
//     this.position = PopupPosition.bottom,
//     this.offset = 8.0,
//     this.width,
//     this.height,
//     this.backgroundColor = Colors.white,
//     this.borderRadius = 8.0,
//     this.boxShadow,
//     this.padding,
//     this.animationDuration = const Duration(milliseconds: 200),
//   });

//   @override
//   State<AutoPositionedPopupMenu> createState() =>
//       _AutoPositionedPopupMenuState();
// }

// class _AutoPositionedPopupMenuState extends State<AutoPositionedPopupMenu>
//     with SingleTickerProviderStateMixin {
//   final GlobalKey _childKey = GlobalKey();
//   OverlayEntry? _overlayEntry;
//   late AnimationController _animationController;
//   late Animation<double> _scaleAnimation;
//   late Animation<double> _opacityAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _animationController = AnimationController(
//       duration: widget.animationDuration,
//       vsync: this,
//     );

//     _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.elasticOut),
//     );

//     _opacityAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
//     );
//   }

//   @override
//   void dispose() {
//     _animationController.dispose();
//     _removeOverlay();
//     super.dispose();
//   }

//   void _showPopup() {
//     if (_overlayEntry != null) return;

//     _overlayEntry = _createOverlayEntry();
//     Overlay.of(context).insert(_overlayEntry!);
//     _animationController.forward();
//   }

//   void _hidePopup() {
//     if (_overlayEntry == null) return;

//     _animationController.reverse().then((_) {
//       _removeOverlay();
//     });
//   }

//   void _removeOverlay() {
//     _overlayEntry?.remove();
//     _overlayEntry = null;
//   }

//   Offset _calculatePosition() {
//     final RenderBox? renderBox =
//         _childKey.currentContext?.findRenderObject() as RenderBox?;
//     if (renderBox == null) return Offset.zero;

//     final position = renderBox.localToGlobal(Offset.zero);
//     final size = renderBox.size;

//     switch (widget.position) {
//       case PopupPosition.top:
//         return Offset(
//           position.dx,
//           position.dy - (widget.height ?? 100) - widget.offset,
//         );
//       case PopupPosition.bottom:
//         return Offset(position.dx, position.dy + size.height + widget.offset);
//       case PopupPosition.left:
//         return Offset(
//           position.dx - (widget.width ?? 200) - widget.offset,
//           position.dy,
//         );
//       case PopupPosition.right:
//         return Offset(position.dx + size.width + widget.offset, position.dy);
//       case PopupPosition.center:
//         return Offset(
//           position.dx + (size.width / 2) - ((widget.width ?? 200) / 2),
//           position.dy + (size.height / 2) - ((widget.height ?? 100) / 2),
//         );
//     }
//   }

//   OverlayEntry _createOverlayEntry() {
//     return OverlayEntry(
//       builder:
//           (context) => GestureDetector(
//             onTap: _hidePopup,
//             behavior: HitTestBehavior.translucent,
//             child: SizedBox(
//               width: double.infinity,
//               height: double.infinity,
//               child: Stack(
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     height: double.infinity,
//                     color: Colors.transparent,
//                   ),
//                   _buildPopupContent(),
//                 ],
//               ),
//             ),
//           ),
//     );
//   }

//   Widget _buildPopupContent() {
//     final position = _calculatePosition();

//     return AnimatedBuilder(
//       animation: _animationController,
//       builder: (context, child) {
//         return Positioned(
//           left: position.dx,
//           top: position.dy,
//           child: Transform.scale(
//             scale: _scaleAnimation.value,
//             child: Opacity(
//               opacity: _opacityAnimation.value,
//               child: GestureDetector(
//                 onTap: () {},
//                 child: Material(
//                   color: Colors.transparent,
//                   child: Container(
//                     width: widget.width,
//                     height: widget.height,
//                     padding: widget.padding ?? EdgeInsets.all(12),
//                     decoration: BoxDecoration(
//                       color: widget.backgroundColor,
//                       borderRadius: BorderRadius.circular(widget.borderRadius),
//                       boxShadow:
//                           widget.boxShadow ??
//                           [
//                             BoxShadow(
//                               color: Colors.black.withValues(alpha: 0.15),
//                               blurRadius: 10,
//                               offset: Offset(0, 4),
//                             ),
//                           ],
//                     ),
//                     child: widget.content,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       key: _childKey,
//       onTap: _showPopup,
//       child: widget.child,
//     );
//   }
// }

enum PopupAlignment {
  topLeft,
  topCenter,
  topRight,
  bottomLeft,
  bottomCenter,
  bottomRight,
  leftTop,
  leftCenter,
  leftBottom,
  rightTop,
  rightCenter,
  rightBottom,
  center,
}

enum PopupPosition { top, bottom, left, right, center }
