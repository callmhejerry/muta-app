import 'dart:async';

import 'package:muta_app/features/forum/entity/forum_message_entity.dart';

abstract class ForumRepository {
  Future<List<ForumMessageEntity>> getLatestMessages({int limit = 20});
  Future<List<ForumMessageEntity>> getOlderMessages({
    required DateTime before,
    int limit = 20,
  });
  Future<ForumMessageEntity> sendMessage({
    required String content,
    String? replyToMessageId,
  });
  Future<ForumMessageEntity> toggleLike({
    required String messageId,
    required bool isLiking,
  });

  Future<ForumMessageEntity> searchForMessage({required String message});
  Stream<ForumMessageEntity> get newMessagesStream;
  Stream<ForumMessageEntity> get messageUpdatesStream;
}

class ForumRepositoryImpl implements ForumRepository {
  // This would typically interact with your API/Firebase/etc.

  @override
  Future<List<ForumMessageEntity>> getLatestMessages({int limit = 20}) async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));

    // Return mock data - replace with actual API call
    return _generateMockMessages();
  }

  @override
  Future<List<ForumMessageEntity>> getOlderMessages({
    required DateTime before,
    int limit = 20,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 800));

    // Return mock older messages - replace with actual API call
    return _generateMockOlderMessages(before);
  }

  @override
  Future<ForumMessageEntity> sendMessage({
    required String content,
    String? replyToMessageId,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 500));

    // Return the sent message - replace with actual API call
    return ForumMessageEntity.sample.copyWith(content: content);
  }

  @override
  Future<ForumMessageEntity> toggleLike({
    required String messageId,
    required bool isLiking,
  }) async {
    // Simulate API call
    await Future.delayed(const Duration(milliseconds: 300));

    // Return updated message - replace with actual API call
    // This is just a mock implementation
    throw UnimplementedError('Implement actual like toggle logic');
  }

  @override
  Stream<ForumMessageEntity> get newMessagesStream {
    // Return stream of new messages from WebSocket/Firebase/etc.
    return const Stream.empty();
  }

  @override
  Stream<ForumMessageEntity> get messageUpdatesStream {
    // Return stream of message updates from WebSocket/Firebase/etc.
    return const Stream.empty();
  }

  List<ForumMessageEntity> _generateMockMessages() {
    // final now = DateTime.now();
    return ForumMessageEntity.sampleList;
  }

  List<ForumMessageEntity> _generateMockOlderMessages(DateTime before) {
    return [
      ForumMessageEntity(
        id: 'old_${before.millisecondsSinceEpoch}',
        authorId: 'user3',
        authorName: 'Charlie Brown',
        authorImage:
            'https://www.google.com/imgres?q=images&imgurl=https%3A%2F%2Fimages.unsplash.com%2Fphoto-1575936123452-b67c3203c357%3Ffm%3Djpg%26q%3D60%26w%3D3000%26ixlib%3Drb-4.1.0%26ixid%3DM3wxMjA3fDB8MHxzZWFyY2h8Mnx8aW1hZ2V8ZW58MHx8MHx8fDA%253D&imgrefurl=https%3A%2F%2Funsplash.com%2Fs%2Fphotos%2Fimage&docid=ExDvm63D_wCvSM&tbnid=-mNI5DBCB_iEPM&vet=12ahUKEwiDluzcic6OAxWaXEEAHWjiNhwQM3oECB4QAA..i&w=3000&h=2000&hcb=2&ved=2ahUKEwiDluzcic6OAxWaXEEAHWjiNhwQM3oECB4QAA',
        content: 'This is an older message from yesterday.',
        createdAt: before.subtract(const Duration(hours: 2)),
        reactionsCount: 3,
        isDeletedByAdmin: false,
      ),
    ];
  }

  @override
  Future<ForumMessageEntity> searchForMessage({required String message}) {
    // TODO: implement searchForMessage
    throw UnimplementedError();
  }
}
