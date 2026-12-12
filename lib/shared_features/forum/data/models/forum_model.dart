import 'package:muta_app/shared_features/forum/entity/forum_chat_entity.dart';

class ForumModel {
  final String id;
  final String type;
  final List<Participant> participants;
  final String name;
  final DateTime createdAt;

  ForumModel({
    required this.createdAt,
    required this.id,
    required this.name,
    required this.participants,
    required this.type,
  });

  factory ForumModel.fromJson(Map<String, dynamic> json) {
    return ForumModel(
      createdAt: DateTime.parse(json['createdAt']).toLocal(),
      id: json['_id'],
      name: json['name'],
      participants: Participant.fromList(json['participants']),
      type: json['type'],
    );
  }

  ForumChatEntity toForumChatEntity() {
    return ForumChatEntity(
      id: id,
      createdAt: createdAt,
      name: name,
      participants: participants,
      type: type,
    );
  }
}

class Participant {
  final String firstName;
  final String lastName;
  final String email;
  final String? image;
  final String id;

  Participant({
    required this.email,
    required this.firstName,
    required this.id,
    required this.image,
    required this.lastName,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      id: json['_id'],
      // null-safe: a participant without an image crashed the forum
      image: json['image'] is Map ? json['image']['imageUrl'] : null,
      lastName: json['lastName'] ?? '',
    );
  }

  static List<Participant> fromList(List participants) {
    return participants
        .whereType<Map>()
        .map((p) => Participant.fromJson(Map<String, dynamic>.from(p)))
        .toList();
  }
}
