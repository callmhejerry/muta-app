import 'package:flutter/widgets.dart';

enum ChallengeTaskEntityStatus { none, done, notDone }

class ChallengeTaskState extends ChangeNotifier {
  final String title;
  final String buttonLabel;
  ChallengeTaskEntityStatus status;

  ChallengeTaskState({
    required this.title,
    this.status = ChallengeTaskEntityStatus.none,
    required this.buttonLabel,
  });

  void changeStatus(ChallengeTaskEntityStatus status) {
    this.status = status;
    notifyListeners();
  }
}
