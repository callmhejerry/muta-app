class ChatListTileEntity {
  final String chatId;
  final String receiverName;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final String? image;
  final bool? isVerified;
  final String receiverId;

  const ChatListTileEntity({
    required this.receiverId,
    required this.receiverName,
    required this.lastMessage,
    required this.chatId,
    required this.lastMessageTime,
    this.image,
    this.isVerified = false,
  });

  String get formattedTime {
    if (lastMessage == null) return '';
    final now = DateTime.now();
    if (now.difference(lastMessageTime!).inDays > 0) {
      return '${lastMessageTime!.month}/${lastMessageTime!.day}';
    } else if (now.difference(lastMessageTime!).inHours > 0) {
      return '${now.difference(lastMessageTime!).inHours}h ago';
    } else if (now.difference(lastMessageTime!).inMinutes > 0) {
      return '${now.difference(lastMessageTime!).inMinutes}m ago';
    } else {
      return 'Just now';
    }
  }

  static List<ChatListTileEntity> sampleData() {
    return [
      ChatListTileEntity(
        chatId: '',
        receiverId: '',
        receiverName: 'Chinedu Jeremiah',
        lastMessage:
            'Usually 3, but somelastMessageTimes I skip breakfast if I’m running late.',
        lastMessageTime: DateTime.now().subtract(Duration(minutes: 5)),
        image: 'assets/images/coach.png',
        isVerified: true,
      ),
      ChatListTileEntity(
        chatId: '',
        receiverId: '',
        receiverName: 'Jane Doe',
        lastMessage: 'Looking forward to our session tomorrow!',
        lastMessageTime: DateTime.now().subtract(Duration(hours: 1)),
        image: 'assets/images/coach.png',
      ),
    ];
  }
}
