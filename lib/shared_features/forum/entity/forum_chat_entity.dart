import 'package:flutter/material.dart';
import 'package:muta_app/shared_features/forum/data/models/forum_model.dart';

class ForumChatEntity extends ChangeNotifier {
  final String id;
  final String type;
  final List<Participant> participants;
  final String name;
  final DateTime createdAt;

  ForumChatEntity({
    required this.id,
    required this.createdAt,
    required this.name,
    required this.participants,
    required this.type,
  });
}
