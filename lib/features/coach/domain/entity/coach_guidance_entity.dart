import 'package:flutter/foundation.dart';

enum CoachGuidanceStatus { sending, sent, failed, pending, seen, done }

class CoachGuidanceEntity extends ChangeNotifier {
  String id;
  String text;
  CoachGuidanceStatus status;
  DateTime createdAt;

  String? previousAction;

  CoachGuidanceEntity({
    required this.createdAt,
    required this.id,
    required this.status,
    required this.text,
  });

  void updateStatus(CoachGuidanceStatus newStatus, String? action) {
    status = newStatus;
    previousAction = action;
    notifyListeners();
  }

  void updateDateId(String newId) {
    id = newId;
    notifyListeners();
  }

  void updateText(String newText, DateTime newDate) {
    text = newText;
    createdAt = newDate;
    notifyListeners();
  }
}
