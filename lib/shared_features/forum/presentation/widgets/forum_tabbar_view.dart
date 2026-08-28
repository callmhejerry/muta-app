import 'package:flutter/material.dart';
import 'package:muta_app/shared_features/forum/presentation/widgets/forum_tab_controller.dart';

class ForumTabbarView extends StatefulWidget {
  final ForumTabController controller;
  final List<Widget> pages;
  const ForumTabbarView({
    super.key,
    required this.controller,
    required this.pages,
  });

  @override
  State<ForumTabbarView> createState() => _ForumTabbarViewState();
}

class _ForumTabbarViewState extends State<ForumTabbarView> {
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        return widget.pages[widget.controller.selectedIndex];
      },
    );
  }
}
