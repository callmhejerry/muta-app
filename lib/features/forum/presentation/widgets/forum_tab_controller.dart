import 'package:flutter/material.dart';

class ForumTabController extends ChangeNotifier {
  ForumTabController({int initialIndex = 0}) {
    selectedIndex = initialIndex;
  }

  late int selectedIndex;

  void selectIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }
}
